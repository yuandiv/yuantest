# -*- coding: utf-8 -*-
"""
AgentState — LangGraph 全局状态定义
节点间通过此状态传递数据，checkpointer 会自动持久化
"""

from __future__ import annotations

from typing import Annotated, Any, Dict, List, Optional, TypedDict

from langgraph.graph import MessagesState


class ReasoningStep(TypedDict):
    """单步推理记录（用于前端展示和调试）"""
    step: int
    tool: str
    input: Any
    output: str


class ToolCallRecord(TypedDict):
    """工具调用记录"""
    tool_call_id: str
    tool_name: str
    tool_args: Any
    result: Optional[Any]
    error: Optional[str]
    is_dangerous: bool


def add_list(left: List, right: List) -> List:
    """列表追加 reducer：右值追加到左值（用于 events/tool_results/reasoning_steps 累积）"""
    if not right:
        return left
    return left + right


class AgentState(MessagesState):
    """
    Agent 全局状态

    继承 MessagesState 自动获得 messages 字段（带 add_messages reducer）。
    以下是额外的状态字段，需要累积的字段使用 Annotated[..., add_list] 指定追加 reducer。
    """
    # ===== 对话上下文 =====
    system_prompt: str
    """系统提示词（build_system_prompt 生成）"""

    tools_definition: List[Dict[str, Any]]
    """OpenAI Function Calling 格式的工具定义"""

    config: Dict[str, Any]
    """运行时 LLM 配置（api_key, model, temperature 等）"""

    # 注意：user（Django User 对象）不可被 msgpack 序列化，
    # 不放入 state，改为通过 LangGraph 运行时 config["configurable"]["user"] 传递

    # ===== Plan-Execute =====
    plan: Optional[Dict[str, Any]]
    """执行计划 {"need_plan": bool, "reason": str, "steps": [...]}"""

    need_planning: bool
    """是否需要规划阶段"""

    plan_confirmed: bool
    """计划是否已人工确认（HITL）"""

    # ===== 执行循环 =====
    iteration: int
    """当前迭代轮次"""

    max_iterations: int
    """最大迭代次数"""

    current_tool_calls: List[Dict[str, Any]]
    """本轮 LLM 返回的 tool_calls"""

    current_response_text: str
    """本轮 LLM 返回的文本内容"""

    current_thinking: str
    """本轮 LLM 返回的思考链内容"""

    has_executed_tools: bool
    """是否已执行过至少一次工具"""

    tool_results: Annotated[List[ToolCallRecord], add_list]
    """所有工具调用结果记录（累积）"""

    reasoning_steps: Annotated[List[ReasoningStep], add_list]
    """推理步骤记录（累积）"""

    # ===== 控制流 =====
    retry_count: int
    """工具调用自愈重试次数"""

    total_usage: Dict[str, int]
    """累计 token 用量 {"prompt_tokens", "completion_tokens", "total_tokens"}"""

    error: Optional[str]
    """错误信息（非空时进入错误处理）"""

    cancelled: bool
    """是否被取消"""

    # ===== SSE 事件流（节点产出的事件，由外层消费） =====
    events: Annotated[List[Dict[str, Any]], add_list]
    """待发送的 SSE 事件列表，外层 agent_stream 消费（累积）"""

    finished: bool
    """是否已完成（用于条件边判断）"""

    analysis_mode: str
    """分析模式：agent / single / cancelled / error"""
