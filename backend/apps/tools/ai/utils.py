# -*- coding: utf-8 -*-
"""
AI 助手工具函数
JSON 修复、思考链提取等
"""

import json
import re
from uuid import UUID


def try_repair_truncated_json(text):
    """
    尝试修复截断的 JSON 字符串
    通过补全未关闭的括号/花括号来恢复部分数据
    """
    if not text or not text.strip():
        return None

    text = text.strip()

    # 先尝试直接解析
    try:
        return json.loads(text)
    except json.JSONDecodeError:
        pass

    # 尝试修复：补全未关闭的括号
    repaired = text
    stack = []
    in_string = False
    escape_next = False

    for ch in repaired:
        if escape_next:
            escape_next = False
            continue
        if ch == '\\' and in_string:
            escape_next = True
            continue
        if ch == '"':
            in_string = not in_string
            continue
        if in_string:
            continue
        if ch in '{[':
            stack.append(ch)
        elif ch == '}' and stack and stack[-1] == '{':
            stack.pop()
        elif ch == ']' and stack and stack[-1] == '[':
            stack.pop()

    # 如果在字符串中被截断，先关闭字符串
    if in_string:
        repaired += '"'

    # 补全未关闭的括号
    while stack:
        opener = stack.pop()
        if opener == '{':
            repaired += '}'
        elif opener == '[':
            repaired += ']'

    try:
        return json.loads(repaired)
    except json.JSONDecodeError:
        return None


def extract_json_from_text(text):
    """
    从文本中提取 JSON 对象
    支持被 markdown 代码块包裹的 JSON
    """
    if not text:
        return None

    # 尝试从 markdown 代码块中提取
    code_block_match = re.search(r'```(?:json)?\s*\n?(.*?)\n?```', text, re.DOTALL)
    if code_block_match:
        json_str = code_block_match.group(1).strip()
        result = safe_json_loads(json_str)
        if result is not None:
            return result

    # 尝试匹配最外层的 { ... } 或 [ ... ]
    for pattern in [r'\{[\s\S]*\}', r'\[[\s\S]*\]']:
        matches = re.finditer(pattern, text)
        for match in matches:
            result = safe_json_loads(match.group())
            if result is not None:
                return result

    return None


def safe_json_loads(text):
    """
    安全的 JSON 解析，带修复
    """
    if not text:
        return None

    text = text.strip()

    # 直接解析
    try:
        return json.loads(text)
    except json.JSONDecodeError:
        pass

    # 尝试修复后解析
    return try_repair_truncated_json(text)


def extract_thinking_content(delta_or_message):
    """
    从 LLM 响应中提取思考链内容
    支持多种格式：
    1. reasoning_content 字段（DeepSeek 等模型原生支持）
    2. reasoning 字段（部分 API 提供商使用）
    3. thinking_delta 字段（流式模式）
    4. thinking 字段（Anthropic Claude thinking 模式等）
    5. thought 字段（部分国产模型使用）
    6. <think...</think 标签解析（QwQ 等模型）
    """
    # 依次检查所有已知字段名（优先级：原生字段 > 通用字段 > 标签解析）
    for field in ("reasoning_content", "reasoning", "thinking_delta", "thinking", "thought"):
        value = delta_or_message.get(field, "")
        if value:
            return value

    # 从 content 中解析 <think 标签
    content = delta_or_message.get("content", "")
    if content and "<think" in content:
        think_match = re.search(r'<think[^>]*>([\s\S]*?)(?:</think|$)', content)
        if think_match:
            return think_match.group(1).strip()

    return ""


def strip_think_tags(content):
    """
    移除 content 中的 <think...</think 标签及其内容
    """
    if not content:
        return content
    return re.sub(r'<think[\s\S]*?</think\s*>', '', content).strip()


def sse_format(data):
    """将数据格式化为 SSE 格式字符串"""
    return f"data: {json.dumps(data, ensure_ascii=False, default=str)}\n\n"
