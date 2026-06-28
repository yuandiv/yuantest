# -*- coding: utf-8 -*-
"""
查询改写/扩展器
对用户原始查询进行改写和扩展，提升召回率

解决短板 #11：直接用原始 query 嵌入，用户口语化提问召回率低

策略：
1. 同义词扩展（内置领域词典 + 通用扩展规则）
2. 查询分解（将复合问题拆分为子查询）
3. 关键词提取（从长文本中提取核心检索词）

不依赖 LLM 调用，纯规则驱动，零延迟零成本
"""

import logging
import re
from typing import List

logger = logging.getLogger(__name__)

# 领域同义词词典（测试管理领域）
_DOMAIN_SYNONYMS = {
    "bug": ["缺陷", "故障", "问题", "error", "issue"],
    "缺陷": ["bug", "故障", "问题"],
    "用例": ["测试用例", "testcase", "test case"],
    "testcase": ["测试用例", "用例"],
    "需求": ["requirement", "功能需求", "user story"],
    "测试计划": ["testplan", "测试方案"],
    "测试报告": ["testreport", "测试总结"],
    "测试设计": ["testdesign", "测试方案设计"],
    "产品": ["product", "项目"],
    "模块": ["module", "组件", "功能模块"],
    "版本": ["version", "release", "迭代"],
    "环境": ["env", "environment", "部署环境"],
    "主机": ["host", "server", "服务器"],
    "执行": ["run", "运行", "trigger"],
    "状态": ["status", "state"],
    "优先级": ["priority", "紧急程度"],
    "覆盖率": ["coverage", "覆盖"],
    "质量": ["quality", "qa"],
}

# 查询扩展停用词
_STOP_WORDS = {
    "的", "了", "是", "在", "我", "有", "和", "就", "不", "人", "都", "一",
    "一个", "上", "也", "很", "到", "说", "要", "去", "你", "会", "着", "没有",
    "看", "好", "自己", "这", "那", "它", "他", "她", "吗", "什么", "怎么",
    "the", "a", "an", "is", "are", "was", "were", "be", "been", "being",
    "have", "has", "had", "do", "does", "did", "will", "would", "could",
    "should", "may", "might", "can", "shall", "to", "of", "in", "for",
    "on", "with", "as", "by", "at", "from", "this", "that",
}


def expand_query(query: str) -> List[str]:
    """
    查询扩展：生成多个改写查询

    Returns:
        扩展后的查询列表（含原始查询），用于多路检索
    """
    if not query or not query.strip():
        return []

    queries = [query]

    # 策略1：同义词扩展
    synonym_query = _expand_synonyms(query)
    if synonym_query and synonym_query != query:
        queries.append(synonym_query)

    # 策略2：关键词提取（去掉停用词，保留核心词）
    keyword_query = _extract_keywords(query)
    if keyword_query and keyword_query != query:
        queries.append(keyword_query)

    # 策略3：去标点的精简版
    clean_query = _clean_query(query)
    if clean_query and clean_query != query and clean_query not in queries:
        queries.append(clean_query)

    return queries


def _expand_synonyms(query: str) -> str:
    """同义词扩展：将查询中的术语替换/补充同义词"""
    expanded = query
    for term, synonyms in _DOMAIN_SYNONYMS.items():
        if term.lower() in expanded.lower():
            # 补充同义词而非替换，保留原始词
            for syn in synonyms[:2]:  # 最多补充2个同义词
                if syn.lower() not in expanded.lower():
                    expanded += f" {syn}"
    return expanded.strip()


def _extract_keywords(query: str) -> str:
    """关键词提取：去掉停用词，保留核心检索词"""
    # 按空格和标点分词
    tokens = re.split(r'[\s,，。；;！!？?、（）()【】\[\]{}""\'\'`]+', query)
    keywords = [
        t for t in tokens
        if t and t.lower() not in _STOP_WORDS and len(t) > 1
    ]
    return " ".join(keywords) if keywords else query


def _clean_query(query: str) -> str:
    """清理查询：去掉多余空白和标点"""
    # 去掉 markdown 格式标记
    cleaned = re.sub(r'[*_`#~\[\]]', '', query)
    # 合并空白
    cleaned = re.sub(r'\s+', ' ', cleaned).strip()
    return cleaned


def decompose_query(query: str) -> List[str]:
    """
    查询分解：将复合问题拆分为子查询

    示例：
        "查询登录功能的用例和缺陷" → ["查询登录功能的用例", "查询登录功能的缺陷"]
        "分析需求覆盖率和缺陷分布" → ["分析需求覆盖率", "分析缺陷分布"]

    Returns:
        子查询列表（如果无法分解则返回 [原始查询]）
    """
    if not query:
        return []

    # 检测并列连接词
    split_patterns = [
        r'(.+?)(?:和|与|及|以及|，还有)(.+)',
        r'(.+?)以及(.+)',
        r'(.+?)同时(.+)',
        r'(.+?)另外(.+)',
    ]

    for pattern in split_patterns:
        match = re.match(pattern, query)
        if match:
            part1 = match.group(1).strip()
            part2 = match.group(2).strip()
            if len(part1) > 3 and len(part2) > 3:
                return [part1, part2]

    return [query]
