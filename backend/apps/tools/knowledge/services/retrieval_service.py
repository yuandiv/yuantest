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
            # 从知识库配置中获取
            from apps.tools.knowledge.models import KnowledgeBase
            try:
                kb = KnowledgeBase.objects.get(id=knowledge_base_ids[0])
                config = {
                    "api_url": kb.embedding_api_url,
                    "api_key": kb.embedding_api_key,
                    "embedding_model": kb.embedding_model,
                    "embedding_dimensions": kb.embedding_dimensions,
                }
                if not top_k or top_k == 4:
                    top_k = kb.top_k
                if not similarity_threshold or similarity_threshold == 0.25:
                    similarity_threshold = kb.similarity_threshold
            except Exception:
                pass

        # Step 1: 嵌入查询
        embedding_service = EmbeddingService(config)
        try:
            query_vector = await embedding_service.embed_query(query)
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
                results = await vector_store.search(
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
        return all_results[:top_k]

    async def search_for_agent(
        self,
        query: str,
        agent_type: str,
        user=None,
    ) -> List[dict]:
        """
        为智能体检索知识库内容
        根据智能体关联的知识库进行搜索
        """
        from apps.tools.knowledge.models import KnowledgeBaseAgent, KnowledgeBase

        # 查找智能体关联的知识库
        bindings = KnowledgeBaseAgent.objects.filter(
            agent_config__agent_type=agent_type,
        ).select_related('knowledge_base', 'agent_config').order_by('-priority')

        if not bindings:
            return []

        # 过滤掉 search_mode=never 的绑定
        active_bindings = [b for b in bindings if b.search_mode != 'never']
        if not active_bindings:
            return []

        kb_ids = [str(b.knowledge_base_id) for b in active_bindings]
        first_kb = active_bindings[0].knowledge_base

        return await self.search(
            query=query,
            knowledge_base_ids=kb_ids,
            top_k=first_kb.top_k,
            similarity_threshold=first_kb.similarity_threshold,
            embedding_config={
                "api_url": first_kb.embedding_api_url,
                "api_key": first_kb.embedding_api_key,
                "embedding_model": first_kb.embedding_model,
                "embedding_dimensions": first_kb.embedding_dimensions,
            },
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
