# -*- coding: utf-8 -*-
"""
RAG 检索服务（P1 增强：混合检索 + Rerank）

P1 优化前：单路向量检索 → 按相似度排序 → 截断
P1 优化后：查询改写 → 多路检索(向量+BM25) → RRF融合 → Cross-Encoder Rerank → 截断

接口完全兼容：search() / search_for_agent() / format_context() 签名不变
调用方（services.py / tool_registry.py / views.py）无需修改
"""

import logging
from typing import List, Optional

from asgiref.sync import sync_to_async

from .embedding_service import EmbeddingService
from .hybrid_retrieval import hybrid_search
from .vector_store import get_vector_store

logger = logging.getLogger(__name__)


class RetrievalService:
    """RAG 检索服务（混合检索 + Rerank）"""

    async def search(
        self,
        query: str,
        knowledge_base_ids: List[str],
        top_k: int = 4,
        similarity_threshold: float = 0.25,
        embedding_config: dict = None,
    ) -> List[dict]:
        """
        混合检索流程（P1 增强）：

        1. 查询改写/扩展（QueryRewriter）
        2. 多路检索：向量检索 + BM25 关键词检索
        3. RRF (Reciprocal Rank Fusion) 融合
        4. Cross-Encoder Rerank 重排序
        5. 返回 top_k 结果

        自动降级：BM25/Rerank 不可用时回退到纯向量检索
        """
        if not query or not knowledge_base_ids:
            return []

        # 获取嵌入配置和知识库参数
        config = embedding_config or {}
        if not config.get("embedding_model"):
            from apps.tools.knowledge.models import KnowledgeBase
            try:
                kb = await sync_to_async(KnowledgeBase.objects.get)(id=knowledge_base_ids[0])
                embed_cfg = kb.embedding_model_config
                if embed_cfg:
                    config = {
                        "api_url": embed_cfg.api_url,
                        "api_key": embed_cfg.api_key,
                        "embedding_model": embed_cfg.model_name,
                    }
                else:
                    logger.warning(f"知识库 {knowledge_base_ids[0]} 未配置嵌入模型")
                    return []
                if not top_k or top_k == 4:
                    top_k = kb.top_k
                if not similarity_threshold or similarity_threshold == 0.25:
                    similarity_threshold = kb.similarity_threshold
            except Exception as e:
                logger.error(f"获取知识库嵌入配置失败: {e}")
                pass

        # 调用混合检索管线
        try:
            results = await hybrid_search(
                query=query,
                knowledge_base_ids=knowledge_base_ids,
                top_k=top_k,
                similarity_threshold=similarity_threshold,
                embedding_config=config,
                enable_rerank=True,
                enable_bm25=True,
                enable_query_expansion=True,
            )
        except Exception as e:
            logger.error(f"混合检索异常，降级为纯向量检索: {e}")
            results = await self._fallback_vector_search(
                query, knowledge_base_ids, top_k, similarity_threshold, config
            )

        if not results:
            logger.info(f"知识库检索无结果: query=\"{query}\", kb_ids={knowledge_base_ids}")
        else:
            scores = [round(r.get("score", 0), 3) for r in results]
            methods = [r.get("retrieval_method", "?") for r in results]
            logger.info(f"知识库检索完成: query=\"{query}\", 结果数={len(results)}, 分数={scores}, 方法={methods}")

        return results

    async def _fallback_vector_search(
        self,
        query: str,
        knowledge_base_ids: List[str],
        top_k: int,
        similarity_threshold: float,
        config: dict,
    ) -> List[dict]:
        """降级：纯向量检索（混合检索失败时使用）"""
        if not config or not config.get("embedding_model"):
            return []

        embedding_service = EmbeddingService(config)
        try:
            query_vector = await sync_to_async(embedding_service.embed_query)(query)
        except Exception as e:
            logger.error(f"降级检索 - 查询嵌入失败: {e}")
            return []

        if not query_vector:
            return []

        vector_store = get_vector_store()
        all_results = []

        for kb_id in knowledge_base_ids:
            try:
                results = await sync_to_async(vector_store.search)(
                    namespace=kb_id,
                    query_vector=query_vector,
                    top_k=top_k,
                    similarity_threshold=similarity_threshold,
                )
                for r in results:
                    r["knowledge_base_id"] = kb_id
                all_results.extend(results)
            except Exception as e:
                logger.error(f"降级检索 - 知识库 {kb_id} 搜索失败: {e}")

        all_results.sort(key=lambda x: x.get("score", 0), reverse=True)
        return all_results[:top_k]

    async def search_for_agent(
        self,
        query: str,
        agent_config,
        user=None,
    ) -> List[dict]:
        """
        为智能体检索知识库内容
        根据智能体关联的知识库进行搜索
        """
        from apps.tools.knowledge.models import KnowledgeBaseAgent

        # 查找智能体关联的知识库
        bindings = await sync_to_async(
            lambda: list(KnowledgeBaseAgent.objects.filter(
                agent_config=agent_config,
            ).select_related('knowledge_base', 'agent_config').order_by('-priority'))
        )()

        if not bindings:
            return []

        # 过滤掉 search_mode=never 的绑定
        active_bindings = [b for b in bindings if b.search_mode != 'never']
        if not active_bindings:
            return []

        kb_ids = [str(b.knowledge_base_id) for b in active_bindings]
        first_kb = active_bindings[0].knowledge_base

        embed_cfg = first_kb.embedding_model_config
        if not embed_cfg:
            return []
        embedding_config = {
            "api_url": embed_cfg.api_url,
            "api_key": embed_cfg.api_key,
            "embedding_model": embed_cfg.model_name,
        }

        return await self.search(
            query=query,
            knowledge_base_ids=kb_ids,
            top_k=first_kb.top_k,
            similarity_threshold=first_kb.similarity_threshold,
            embedding_config=embedding_config,
        )

    def format_context(self, results: List[dict]) -> str:
        """将检索结果格式化为上下文文本"""
        if not results:
            return ""

        context_parts = []
        for i, result in enumerate(results, 1):
            title = result.get("metadata", {}).get("title", "未知来源")
            content = result.get("content", "")
            score = result.get("score", 0)
            context_parts.append(
                f"[来源 {i}: {title} (相关度: {score:.2f})]\n{content}"
            )

        return "\n\n---\n\n".join(context_parts)


# 全局实例
retrieval_service = RetrievalService()
