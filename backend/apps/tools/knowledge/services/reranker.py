# -*- coding: utf-8 -*-
"""
本地 Reranker
基于 sentence-transformers + BAAI/bge-reranker 模型，对检索结果重排序

解决短板 #10：无重排序，检索后直接按向量相似度排序截断，排序质量受限

特点：
1. 本地部署，无需外部 API（避免延迟和成本）
2. 模型惰性加载（首次使用时加载，之后缓存）
3. Cross-Encoder 架构，比 bi-encoder 向量检索排序更精确
4. 自动降级：模型加载失败时跳过 rerank，返回原始排序
"""

import logging
import os
from typing import Dict, List, Optional

logger = logging.getLogger(__name__)

# 默认 rerank 模型（BAAI/bge-reranker-base，中英文支持好，体积小）
DEFAULT_RERANKER_MODEL = "BAAI/bge-reranker-base"

# 全局模型缓存
_reranker_model = None
_reranker_model_name = None


class LocalReranker:
    """本地 Cross-Encoder Reranker"""

    def __init__(self, model_name: str = DEFAULT_RERANKER_MODEL):
        self.model_name = model_name
        self._model = None

    def _load_model(self):
        """惰性加载 rerank 模型"""
        if self._model is not None:
            return self._model

        try:
            from sentence_transformers import CrossEncoder

            logger.info(f"加载 Reranker 模型: {self.model_name}")
            self._model = CrossEncoder(
                self.model_name,
                max_length=512,
                device="cpu",  # 生产环境默认 CPU，避免 GPU 内存竞争
            )
            logger.info(f"Reranker 模型加载成功: {self.model_name}")
        except ImportError:
            logger.warning("sentence-transformers 未安装，Rerank 不可用")
            self._model = None
        except Exception as e:
            logger.warning(f"Reranker 模型加载失败，将跳过重排序: {e}")
            self._model = None

        return self._model

    def rerank(
        self,
        query: str,
        documents: List[Dict],
        top_k: int = 4,
    ) -> List[Dict]:
        """
        对检索结果重排序

        Args:
            query: 用户查询
            documents: 检索结果 [{"content": str, "score": float, "metadata": dict, ...}, ...]
            top_k: 重排序后返回的 top_k 结果

        Returns:
            重排序后的 top_k 结果，score 字段更新为 rerank 分数
        """
        if not documents or not query:
            return documents[:top_k]

        model = self._load_model()
        if model is None:
            # 模型不可用，降级为原始排序
            logger.debug("Reranker 模型不可用，跳过重排序")
            return documents[:top_k]

        # 构造 Cross-Encoder 输入：(query, document) 对
        pairs = [(query, doc.get("content", "")) for doc in documents]

        try:
            # Cross-Encoder 预测相关性分数
            scores = model.predict(pairs)
        except Exception as e:
            logger.error(f"Rerank 预测失败，返回原始排序: {e}")
            return documents[:top_k]

        # 将 rerank 分数附加到文档
        reranked = []
        for i, doc in enumerate(documents):
            doc_copy = dict(doc)
            # 保存原始向量分数，更新为 rerank 分数
            doc_copy["original_score"] = doc.get("score", 0)
            doc_copy["score"] = float(scores[i])
            reranked.append(doc_copy)

        # 按 rerank 分数降序排序
        reranked.sort(key=lambda x: x["score"], reverse=True)

        # 归一化 rerank 分数到 0-1 范围（便于前端展示）
        if reranked:
            max_score = reranked[0]["score"]
            min_score = reranked[-1]["score"]
            score_range = max_score - min_score
            if score_range > 0:
                for doc in reranked:
                    doc["score"] = round((doc["score"] - min_score) / score_range, 4)

        return reranked[:top_k]


def get_reranker(model_name: str = DEFAULT_RERANKER_MODEL) -> LocalReranker:
    """
    获取全局 Reranker 实例（单例，模型只加载一次）

    Args:
        model_name: rerank 模型名称，默认 BAAI/bge-reranker-base

    Returns:
        LocalReranker 实例
    """
    global _reranker_model, _reranker_model_name

    if _reranker_model is None or _reranker_model_name != model_name:
        _reranker_model = LocalReranker(model_name)
        _reranker_model_name = model_name

    return _reranker_model


def rerank_results(
    query: str,
    documents: List[Dict],
    top_k: int = 4,
    model_name: str = DEFAULT_RERANKER_MODEL,
) -> List[Dict]:
    """
    Rerank 便捷接口

    Args:
        query: 用户查询
        documents: 待重排序的文档列表
        top_k: 返回 top_k 结果
        model_name: rerank 模型名称

    Returns:
        重排序后的 top_k 文档列表
    """
    reranker = get_reranker(model_name)
    return reranker.rerank(query, documents, top_k=top_k)
