# -*- coding: utf-8 -*-
"""
文本分块器
基于 LangChain RecursiveCharacterTextSplitter 实现递归字符分割
参照 AnythingLLM 的 TextSplitter 设计
"""

import logging
from typing import List

logger = logging.getLogger(__name__)

# 默认分块参数
DEFAULT_CHUNK_SIZE = 1000
DEFAULT_CHUNK_OVERLAP = 20


def split_text(
    text: str,
    chunk_size: int = DEFAULT_CHUNK_SIZE,
    chunk_overlap: int = DEFAULT_CHUNK_OVERLAP,
    separators: List[str] = None,
) -> List[str]:
    """
    递归字符分割文本
    优先使用 LangChain 的 RecursiveCharacterTextSplitter，不可用时回退到简单分割
    """
    if not text or not text.strip():
        return []

    try:
        from langchain_text_splitters import RecursiveCharacterTextSplitter
        splitter = RecursiveCharacterTextSplitter(
            chunk_size=chunk_size,
            chunk_overlap=chunk_overlap,
            separators=separators or ["\n\n", "\n", "。", "！", "？", ".", "!", "?", " ", ""],
            length_function=len,
        )
        chunks = splitter.split_text(text)
        return chunks
    except ImportError:
        logger.warning("langchain-text-splitters 未安装，使用简单分割")
        return _simple_split(text, chunk_size, chunk_overlap)


def _simple_split(text: str, chunk_size: int, chunk_overlap: int) -> List[str]:
    """简单字符分割（回退方案）"""
    chunks = []
    start = 0
    while start < len(text):
        end = start + chunk_size
        chunk = text[start:end]
        if chunk.strip():
            chunks.append(chunk)
        start = end - chunk_overlap
        if start >= len(text):
            break
    return chunks


def estimate_token_count(text: str) -> int:
    """估算文本的 token 数量（中文约1.5字/token，英文约4字符/token）"""
    chinese_chars = sum(1 for c in text if '\u4e00' <= c <= '\u9fff')
    other_chars = len(text) - chinese_chars
    return int(chinese_chars / 1.5 + other_chars / 4)
