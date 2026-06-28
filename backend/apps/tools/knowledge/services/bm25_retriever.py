# -*- coding: utf-8 -*-
"""
BM25 关键词检索器
基于 rank-bm25 库实现，从 DocumentChunk 表构建索引

解决短板 #9：单路向量检索无法匹配专有名词/ID 等精确关键词场景
与向量检索互补，通过混合检索管线融合结果
"""

import logging
import re
import unicodedata
from typing import Dict, List, Optional

logger = logging.getLogger(__name__)

# 全局 BM25 索引缓存 {kb_id: BM25Index}
_bm25_indexes: Dict[str, "BM25Index"] = {}
# 索引版本号（知识库文档变更时递增，触发重建）
_index_versions: Dict[str, int] = {}


def _tokenize_zh(text: str) -> List[str]:
    """
    中文分词（轻量级，不依赖 jieba）
    按字符 + 英文单词混合切分，适合 BM25
    """
    if not text:
        return []

    tokens = []
    # 提取英文单词
    english_words = re.findall(r'[a-zA-Z][a-zA-Z0-9_\-]+', text)
    tokens.extend([w.lower() for w in english_words])

    # 提取数字
    numbers = re.findall(r'\d+', text)
    tokens.extend(numbers)

    # 中文按字符切分（单字）
    for char in text:
        if '\u4e00' <= char <= '\u9fff':
            tokens.append(char)

    return tokens


class BM25Index:
    """单个知识库的 BM25 索引"""

    def __init__(self, kb_id: str):
        self.kb_id = kb_id
        self._corpus: List[str] = []          # 分块文本列表
        self._tokenized: List[List[str]] = []  # 分词后的列表
        self._metadata: List[Dict] = []        # 每个分块的元数据
        self._bm25 = None
        self._chunk_ids: List[str] = []        # 向量ID（用于与向量检索结果对齐）

    def build_from_chunks(self, chunks: List[Dict[str, any]]):
        """
        从分块数据构建索引

        Args:
            chunks: [{"content": str, "metadata": dict, "vector_id": str}, ...]
        """
        try:
            from rank_bm25 import BM25Okapi
        except ImportError:
            logger.warning("rank-bm25 未安装，BM25 检索不可用")
            return

        self._corpus = [c["content"] for c in chunks]
        self._tokenized = [_tokenize_zh(c) for c in self._corpus]
        self._metadata = [c.get("metadata", {}) for c in chunks]
        self._chunk_ids = [c.get("vector_id", "") for c in chunks]

        # 过滤空文档
        valid_docs = [(i, toks) for i, toks in enumerate(self._tokenized) if toks]
        if valid_docs:
            valid_indices = [i for i, _ in valid_docs]
            valid_tokenized = [toks for _, toks in valid_docs]
            self._bm25 = BM25Okapi(valid_tokenized)
            self._valid_indices = valid_indices
        else:
            self._bm25 = None
            self._valid_indices = []

        logger.info(f"BM25 索引构建完成: kb={self.kb_id}, 分块数={len(self._corpus)}")

    def search(self, query: str, top_k: int = 10) -> List[Dict]:
        """
        BM25 关键词检索

        Returns:
            [{"id": str, "content": str, "score": float, "metadata": dict}, ...]
        """
        if not self._bm25 or not query:
            return []

        query_tokens = _tokenize_zh(query)
        if not query_tokens:
            return []

        try:
            scores = self._bm25.get_scores(query_tokens)
        except Exception as e:
            logger.error(f"BM25 检索失败: {e}")
            return []

        # 按 score 降序排序，取 top_k
        ranked = sorted(
            enumerate(scores),
            key=lambda x: x[1],
            reverse=True,
        )[:top_k]

        results = []
        for valid_idx, score in ranked:
            if score <= 0:
                continue
            orig_idx = self._valid_indices[valid_idx]
            results.append({
                "id": self._chunk_ids[orig_idx] if orig_idx < len(self._chunk_ids) else "",
                "content": self._corpus[orig_idx],
                "score": float(score),
                "metadata": self._metadata[orig_idx] if orig_idx < len(self._metadata) else {},
            })

        return results

    @property
    def is_empty(self) -> bool:
        return self._bm25 is None or len(self._corpus) == 0


def get_bm25_index(kb_id: str) -> Optional[BM25Index]:
    """
    获取或构建知识库的 BM25 索引（带缓存）

    缓存策略：基于知识库的 vector_count 和 doc_count 判断是否需要重建
    """
    from apps.tools.knowledge.models import KnowledgeBase, DocumentChunk

    try:
        kb = KnowledgeBase.objects.get(id=kb_id)
    except KnowledgeBase.DoesNotExist:
        return None

    # 检查缓存是否有效
    cache_key = f"{kb_id}:{kb.vector_count}:{kb.doc_count}"
    cached = _bm25_indexes.get(kb_id)

    if cached and _index_versions.get(kb_id) == cache_key:
        return cached

    # 构建索引
    chunks_qs = DocumentChunk.objects.filter(
        document__knowledge_base_id=kb_id
    ).values("content", "metadata", "vector_id")

    chunks_data = [
        {
            "content": c["content"],
            "metadata": c["metadata"] or {},
            "vector_id": c["vector_id"],
        }
        for c in chunks_qs
    ]

    if not chunks_data:
        _bm25_indexes[kb_id] = None
        _index_versions[kb_id] = cache_key
        return None

    index = BM25Index(kb_id)
    index.build_from_chunks(chunks_data)

    _bm25_indexes[kb_id] = index
    _index_versions[kb_id] = cache_key

    return index


def invalidate_bm25_index(kb_id: str):
    """使知识库的 BM25 索引缓存失效（文档变更时调用）"""
    _bm25_indexes.pop(kb_id, None)
    _index_versions.pop(kb_id, None)
    logger.info(f"BM25 索引缓存已失效: kb={kb_id}")


def search_bm25(kb_id: str, query: str, top_k: int = 10) -> List[Dict]:
    """
    BM25 检索便捷接口

    Returns:
        [{"id": str, "content": str, "score": float, "metadata": dict}, ...]
    """
    index = get_bm25_index(kb_id)
    if not index or index.is_empty:
        return []
    return index.search(query, top_k=top_k)
