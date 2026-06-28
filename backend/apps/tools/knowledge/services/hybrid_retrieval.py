# -*- coding: utf-8 -*-
"""
混合检索管线
向量检索 + BM25 关键词检索 → RRF 融合 → Cross-Encoder Rerank

解决短板：
- #9 单路向量检索 → 混合检索（向量 + BM25）
- #10 无重排序 → Cross-Encoder Rerank
- #11 无查询改写 → 多查询扩展 + 融合

流程：
1. QueryRewriter 对原始查询扩展生成多个改写查询
2. 每个改写查询分别执行向量检索和 BM25 检索
3. 使用 RRF (Reciprocal Rank Fusion) 融合多路检索结果
4. Cross-Encoder Reranker 对融合结果重排序
5. 返回 top_k 结果
"""

import logging
from typing import Dict, List, Optional

from asgiref.sync import sync_to_async

from .bm25_retriever import search_bm25
from .embedding_service import EmbeddingService
from .query_rewriter import expand_query, decompose_query
from .reranker import rerank_results
from .vector_store import get_vector_store

logger = logging.getLogger(__name__)

# RRF 融合参数
RRF_K = 60  # RRF 常数，控制排名权重


async def hybrid_search(
    query: str,
    knowledge_base_ids: List[str],
    top_k: int = 4,
    similarity_threshold: float = 0.25,
    embedding_config: dict = None,
    enable_rerank: bool = True,
    enable_bm25: bool = True,
    enable_query_expansion: bool = True,
) -> List[Dict]:
    """
    混合检索主入口

    Args:
        query: 用户原始查询
        knowledge_base_ids: 知识库 ID 列表
        top_k: 最终返回的结果数
        similarity_threshold: 向量检索相似度阈值
        embedding_config: 嵌入模型配置
        enable_rerank: 是否启用 Rerank（可关闭以降低延迟）
        enable_bm25: 是否启用 BM25 检索
        enable_query_expansion: 是否启用查询扩展

    Returns:
        [{"id": str, "content": str, "score": float, "metadata": dict, "knowledge_base_id": str}, ...]
    """
    if not query or not knowledge_base_ids:
        return []

    # ===== Step 1: 查询改写/扩展 =====
    if enable_query_expansion:
        # 先分解复合查询
        sub_queries = decompose_query(query)
        # 对每个子查询扩展
        all_queries = []
        for sq in sub_queries:
            all_queries.extend(expand_query(sq))
        # 去重
        all_queries = list(dict.fromkeys(all_queries))
    else:
        all_queries = [query]

    logger.info(f"混合检索: query=\"{query}\", 扩展查询数={len(all_queries)}, 知识库数={len(knowledge_base_ids)}")

    # ===== Step 2: 多路检索 =====
    # 每路检索取 top_k * 3（扩大召回，rerank 后再截断）
    retrieve_top_k = top_k * 3 if enable_rerank else top_k

    vector_results = await _multi_query_vector_search(
        all_queries, knowledge_base_ids, retrieve_top_k, similarity_threshold, embedding_config
    )

    bm25_results = []
    if enable_bm25:
        bm25_results = await _multi_query_bm25_search(
            all_queries, knowledge_base_ids, retrieve_top_k
        )

    # ===== Step 3: RRF 融合 =====
    fused_results = _rrf_fuse([vector_results, bm25_results])

    if not fused_results:
        logger.info(f"混合检索无结果: query=\"{query}\"")
        return []

    # ===== Step 4: Rerank =====
    if enable_rerank and len(fused_results) > 1:
        try:
            reranked = rerank_results(query, fused_results, top_k=top_k)
            logger.info(f"Rerank 完成: 输入={len(fused_results)}, 输出={len(reranked)}")
            results = reranked
        except Exception as e:
            logger.warning(f"Rerank 失败，使用 RRF 融合结果: {e}")
            results = fused_results[:top_k]
    else:
        results = fused_results[:top_k]

    # 补充 knowledge_base_id 信息
    for r in results:
        if "knowledge_base_id" not in r:
            # 从 metadata 中推断或留空
            r["knowledge_base_id"] = r.get("metadata", {}).get("knowledge_base_id", "")

    scores = [round(r.get("score", 0), 3) for r in results]
    logger.info(f"混合检索完成: query=\"{query}\", 结果数={len(results)}, 分数={scores}")

    return results


async def _multi_query_vector_search(
    queries: List[str],
    knowledge_base_ids: List[str],
    top_k: int,
    similarity_threshold: float,
    embedding_config: dict,
) -> List[Dict]:
    """多查询向量检索"""
    if not embedding_config or not embedding_config.get("embedding_model"):
        # 从知识库获取嵌入配置
        from apps.tools.knowledge.models import KnowledgeBase
        try:
            kb = await sync_to_async(KnowledgeBase.objects.get)(id=knowledge_base_ids[0])
            embed_cfg = kb.embedding_model_config
            if embed_cfg:
                embedding_config = {
                    "api_url": embed_cfg.api_url,
                    "api_key": embed_cfg.api_key,
                    "embedding_model": embed_cfg.model_name,
                }
        except Exception as e:
            logger.error(f"获取知识库嵌入配置失败: {e}")
            return []

    if not embedding_config or not embedding_config.get("embedding_model"):
        return []

    embedding_service = EmbeddingService(embedding_config)
    vector_store = get_vector_store()
    all_results = []

    for q in queries:
        try:
            query_vector = await sync_to_async(embedding_service.embed_query)(q)
        except Exception as e:
            logger.error(f"查询嵌入失败 (query={q[:50]}): {e}")
            continue

        if not query_vector:
            continue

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
                    r["retrieval_method"] = "vector"
                all_results.extend(results)
            except Exception as e:
                logger.error(f"向量检索失败 (kb={kb_id}): {e}")

    return all_results


async def _multi_query_bm25_search(
    queries: List[str],
    knowledge_base_ids: List[str],
    top_k: int,
) -> List[Dict]:
    """多查询 BM25 检索"""
    all_results = []

    for q in queries:
        for kb_id in knowledge_base_ids:
            try:
                results = await sync_to_async(search_bm25)(kb_id, q, top_k=top_k)
                for r in results:
                    r["knowledge_base_id"] = kb_id
                    r["retrieval_method"] = "bm25"
                all_results.extend(results)
            except Exception as e:
                logger.error(f"BM25 检索失败 (kb={kb_id}): {e}")

    return all_results


def _rrf_fuse(result_lists: List[List[Dict]]) -> List[Dict]:
    """
    Reciprocal Rank Fusion (RRF) 融合多路检索结果

    RRF 公式: score(d) = Σ 1 / (k + rank_i(d))
    其中 k 是常数（默认60），rank_i(d) 是文档 d 在第 i 路检索中的排名

    优势：
    - 无需归一化不同检索器的分数（向量相似度 vs BM25 分数量纲不同）
    - 只依赖排名，对异常值鲁棒
    - 简单高效，无参数调优

    Args:
        result_lists: 多路检索结果列表

    Returns:
        融合后的结果列表，按 RRF 分数降序
    """
    # 以 content 为 key 聚合（同一文档可能被多路检索命中）
    doc_scores: Dict[str, float] = {}  # content_hash → rrf_score
    doc_map: Dict[str, Dict] = {}      # content_hash → 完整文档

    for result_list in result_lists:
        if not result_list:
            continue
        for rank, doc in enumerate(result_list, 1):
            # 使用 content 的前200字符作为去重 key（避免完全相同但ID不同的情况）
            content_key = doc.get("content", "")[:200]
            if not content_key:
                continue

            rrf_score = 1.0 / (RRF_K + rank)
            doc_scores[content_key] = doc_scores.get(content_key, 0) + rrf_score

            # 保留第一次出现的完整文档（含 metadata）
            if content_key not in doc_map:
                doc_map[content_key] = doc

    # 按 RRF 分数降序排序
    sorted_keys = sorted(doc_scores.keys(), key=lambda k: doc_scores[k], reverse=True)

    fused = []
    for key in sorted_keys:
        doc = doc_map[key]
        doc["score"] = doc_scores[key]
        doc["fusion_method"] = "rrf"
        fused.append(doc)

    return fused
