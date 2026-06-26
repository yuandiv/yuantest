# -*- coding: utf-8 -*-
"""
RAG 检索服务
实现查询嵌入 → 向量搜索 → 结果组装的完整检索流程
"""

import logging
from typing import List, Optional

from .embedding_service import EmbeddingService
from .vector_store import get_vector_store

logger = logging.getLogger(__name__)


class RetrievalService:
    """RAG 检索服务"""

    async def search(
        self,
        query: str,
        knowledge_base_ids: List[str],
        top_k: int = 4,
        similarity_threshold: float = 0.25,
        embedding_config: dict = None,
    ) -> List[dict]:
        """
        RAG 检索流程：
        1. 将 query 嵌入为向量
        2. 在各知识库的向量空间中执行相似性搜索
        3. 合并结果、按相似度排序、返回 top_k
        """
        if not query or not knowledge_base_ids:
            return []

        # 获取嵌入配置
        config = embedding_config or {}
        if not config.get("embedding_model"):
            # 从知识库关联的集中模型中获取配置
            from apps.tools.knowledge.models import KnowledgeBase
            try:
                from asgiref.sync import sync_to_async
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

        # Step 1: 嵌入查询
        embedding_service = EmbeddingService(config)
        try:
            query_vector = await sync_to_async(embedding_service.embed_query)(query)
        except Exception as e:
            logger.error(f"查询嵌入失败: {e}")
            return []

        if not query_vector:
            return []

        # Step 2: 在各知识库中搜索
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
                # 添加知识库信息
                for r in results:
                    r["knowledge_base_id"] = kb_id
                all_results.extend(results)
            except Exception as e:
                logger.error(f"知识库 {kb_id} 搜索失败: {e}")

        # Step 3: 合并排序
        all_results.sort(key=lambda x: x.get("score", 0), reverse=True)
        top_results = all_results[:top_k]
        if not top_results:
            logger.info(f"知识库检索无结果: query=\"{query}\", kb_ids={knowledge_base_ids}, threshold={similarity_threshold}")
        else:
            scores = [round(r.get("score", 0), 3) for r in top_results]
            logger.info(f"知识库检索完成: query=\"{query}\", 结果数={len(top_results)}, 分数={scores}")
        return top_results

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
        from apps.tools.knowledge.models import KnowledgeBaseAgent, KnowledgeBase
        from asgiref.sync import sync_to_async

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
