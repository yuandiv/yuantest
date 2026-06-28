# -*- coding: utf-8 -*-
"""
LangGraph 节点实现
每个节点是一个 async 函数，接收 AgentState 返回状态增量。
复用现有 LLMService / ToolRegistry / MCPClientManager，不重写 LLM 调用逻辑。
"""

import asyncio
import json
import logging
import re
from typing import Any, Dict, List, Optional

from langchain_core.runnables import RunnableConfig

from asgiref.sync import sync_to_async

from ..llm_service import LLMService
from ..tool_registry import ToolRegistry
from ..utils import sse_format, extract_thinking_content, strip_think_tags
from .state import AgentState

logger = logging.getLogger(__name__)

# 检测 LLM 口头说要做但未实际调用工具的文本模式
# 模式 1："先查询再操作"（我先查询/让我先查找...）
# 模式 2："声称要执行操作"（我将为您创建/我来帮你创建/为您生成...）
_INTENT_PATTERN = re.compile(
    r'(?:'
    # 模式 1：先查询后操作
    r'(?:我[先需]|让我先|需要先|先[来去]).{0,10}(?:查询|查找|获取|查看|搜索|核实|检查|检索|确认|查一[下回]|看看)'
    # 模式 2：声称要做但没做（创建/生成/新增/删除/修改/更新/添加等动作词）
    r'|(?:我将|我来|让我|为您|帮你|为你).{0,10}(?:创建|生成|新增|添加|删除|修改|更新|编写|制作|建立|设计|配置)'
    r')',
    re.IGNORECASE,
)


def _emit_event(
    events: List[Dict[str, Any]],
    event: Dict[str, Any],
    queue: Optional[asyncio.Queue] = None,
):
    """
    将事件同时放入 events 列表（供 state 返回）和 Queue（实时推送到前端）

    高频事件（content/thinking/tool_call/tool_result 等）通过此函数实时推送，
    低频事件（agent_start/done/usage 等）也通过此函数推送以保证一致性。
    
    添加 _queue_pushed 标记，避免 graph.astream 返回的 events 在外层被重复 yield。
    """
    event["_queue_pushed"] = True  # 标记已通过 Queue 推送，避免重复
    events.append(event)
    if queue is not None:
        try:
            queue.put_nowait(event)
        except asyncio.QueueFull:
            logger.warning("流式事件队列已满，丢弃事件（不影响功能，仅影响实时性）")


# ============================================================
# 节点 1：Router（路由判断）
# ============================================================
async def router_node(state: AgentState) -> Dict[str, Any]:
    """
    路由节点：判断任务是否需要规划阶段
    简单任务（单次查询/创建）直接进入 Executor
    复杂任务（多步骤）先进入 Planner
    """
    messages = state["messages"]
    user_message = ""
    if messages:
        last_msg = messages[-1]
        content = last_msg.get("content", "") if isinstance(last_msg, dict) else getattr(last_msg, "content", "")
        user_message = content or ""

    need_planning = _detect_complex_task(user_message)

    return {
        "need_planning": need_planning,
        "events": [{"type": "router", "need_planning": need_planning}],
    }


def _detect_complex_task(user_message: str) -> bool:
    """
    检测是否为复杂任务（需要规划）
    简单启发式：含多步骤关键词 / 涉及多个对象创建 / 含"然后""接着""之后"等串联词
    """
    if not user_message or len(user_message) < 10:
        return False

    # 多步骤串联词
    sequence_words = ["然后", "接着", "之后", "再", "同时", "并且创建", "批量", "流程"]
    has_sequence = any(w in user_message for w in sequence_words)

    # 多对象操作
    multi_object_patterns = [
        r"创建.*(?:和|、|以及).*",
        r"(?:需求|用例|缺陷).*(?:需求|用例|缺陷)",
        r"分析.*生成.*",
        r"评估.*建议.*",
    ]
    has_multi = any(re.search(p, user_message) for p in multi_object_patterns)

    return has_sequence or has_multi


# ============================================================
# 节点 2：Planner（计划生成 + HITL 确认）
# ============================================================
async def planner_node(state: AgentState, config: RunnableConfig) -> Dict[str, Any]:
    """
    计划生成节点：
    1. 调用 LLM 生成结构化执行计划（JSON）
    2. 产出 plan 事件供前端展示
    3. 如果计划涉及危险操作，标记需要人工确认

    注意：实际的中断（interrupt_before）在图构建时配置，
    此节点只负责生成计划数据，是否中断由图的 interrupt 机制决定。
    """
    llm_config = state["config"]
    messages = state["messages"]
    system_prompt = state["system_prompt"]
    # user 通过运行时 config 传递（不可序列化，不存入 state）
    user = config.get("configurable", {}).get("user")

    llm_service = LLMService(llm_config)

    plan_prompt = """你是一个任务规划专家。请分析用户的请求，生成一个结构化的执行计划。

输出格式（必须是合法 JSON）：
```json
{
  "need_plan": true,
  "reason": "简要说明为什么需要规划",
  "steps": [
    {
      "step": 1,
      "action": "工具名称",
      "description": "这一步要做什么",
      "args": {"参数名": "参数值"},
      "is_dangerous": false
    }
  ]
}
```

规则：
1. 如果用户请求只需1-2步简单操作，设置 need_plan=false
2. 如果涉及3步以上操作或多对象关联操作，设置 need_plan=true
3. steps 中的 action 必须是可用工具名称
4. 参数值如果不确定（需查询才能获得），用 "TO_BE_QUERIED" 标记
5. 涉及删除操作时 is_dangerous=true"""

    plan_messages = [{"role": "system", "content": system_prompt}]
    for msg in messages:
        role = msg.get("role", "user") if isinstance(msg, dict) else getattr(msg, "role", "user")
        content = msg.get("content", "") if isinstance(msg, dict) else getattr(msg, "content", "")
        if role in ("user", "assistant"):
            plan_messages.append({"role": role, "content": content})
    plan_messages.append({
        "role": "user",
        "content": "请先分析上述请求，生成执行计划（JSON格式）。只输出JSON，不要其他内容。"
    })

    # 调用 LLM 生成计划（非流式，直接 chat）
    plan_content = ""
    try:
        result = await llm_service.chat(plan_messages, temperature=0.3, max_tokens=2048)
        plan_content = result.get("content", "")
    except Exception as e:
        logger.warning(f"计划生成失败，降级为无需计划: {e}")
        return {
            "plan": {"need_plan": False, "reason": f"规划失败: {e}", "steps": []},
            "plan_confirmed": True,
            "events": [],
        }

    plan = _parse_plan_json(plan_content)

    # 检查计划是否包含危险操作
    has_dangerous = any(
        step.get("is_dangerous", False) or step.get("action") == "delete_object"
        for step in plan.get("steps", [])
    )

    events = []
    if plan.get("need_plan") and plan.get("steps"):
        events.append({
            "type": "plan",
            "steps": plan["steps"],
            "reason": plan.get("reason", ""),
            "has_dangerous": has_dangerous,
        })

    # 如果无危险操作或不需要计划，直接标记已确认
    # 危险操作的人工确认通过图的 interrupt 机制处理
    plan_confirmed = (not plan.get("need_plan")) or (not has_dangerous)

    return {
        "plan": plan,
        "plan_confirmed": plan_confirmed,
        "events": events,
    }


def _parse_plan_json(content: str) -> Dict[str, Any]:
    """解析 LLM 返回的计划 JSON"""
    json_match = re.search(r'```json\s*(.*?)\s*```', content, re.DOTALL)
    if json_match:
        content = json_match.group(1)
    else:
        json_match = re.search(r'\{.*\}', content, re.DOTALL)
        if json_match:
            content = json_match.group(0)

    try:
        return json.loads(content)
    except json.JSONDecodeError:
        logger.warning(f"计划 JSON 解析失败: {content[:200]}")
        return {"need_plan": False, "reason": "计划解析失败", "steps": []}


# ============================================================
# 节点 3：Executor（LLM 调用 + 并行工具执行）
# ============================================================
async def executor_node(state: AgentState, config: RunnableConfig) -> Dict[str, Any]:
    """
    执行节点（核心）：
    1. 调用 LLM（带工具定义，流式）
    2. 流式产出 content / thinking 事件（同时通过 asyncio.Queue 实时推送）
    3. 如果有 tool_calls → 并行执行所有工具 → 产出 tool_call/tool_result 事件
    4. 如果无 tool_calls → 标记 finished

    注意：此处只执行一轮 LLM 调用，是否继续循环由图的条件边决定。
    """
    llm_config = state["config"]
    messages = list(state["messages"])
    system_prompt = state["system_prompt"]
    tools = state.get("tools_definition", [])
    # user 通过运行时 config 传递（不可序列化，不存入 state）
    user = config.get("configurable", {}).get("user")
    # 流式事件实时推送队列（从 config 注入，避免 msgpack 序列化问题）
    # executor_node 产出的高频事件（content/thinking/tool_call 等）
    # 通过此 Queue 实时推送到前端，而非等待节点完成后批量推送
    _stream_queue: Optional[asyncio.Queue] = config.get("configurable", {}).get("_stream_queue")
    iteration = state.get("iteration", 0) + 1
    max_iterations = state.get("max_iterations", 10)
    # tool_results / reasoning_steps 使用 add_list reducer 自动累积，
    # 节点只需收集本轮新增项
    new_tool_results: List[Dict[str, Any]] = []
    new_reasoning_steps: List[Dict[str, Any]] = []
    total_usage = dict(state.get("total_usage", {"prompt_tokens": 0, "completion_tokens": 0, "total_tokens": 0}))

    events: List[Dict[str, Any]] = []

    # 取消检查
    if state.get("cancelled"):
        _emit_event(events, {"type": "done", "analysis_mode": "cancelled"}, _stream_queue)
        return {"events": events, "finished": True, "analysis_mode": "cancelled"}

    # 达到最大迭代次数
    if iteration > max_iterations:
        logger.warning(f"Agent Loop 达到最大循环次数 {max_iterations}")
        messages.append({
            "role": "user",
            "content": "你已达到最大执行次数。请根据以上执行过程，给用户一个明确的总结：已完成什么、未完成什么、建议下一步怎么做。"
        })
        llm_service = LLMService(llm_config)
        summary_events, summary_text, _ = await _call_llm_stream_simple(
            llm_service, messages, system_prompt, iteration, _stream_queue
        )
        events.extend(summary_events)
        _emit_event(events, {"type": "usage", "usage": total_usage}, _stream_queue)
        _emit_event(events, {
            "type": "done",
            "analysis_mode": "agent",
            "reasoning_steps": state.get("reasoning_steps", []) + new_reasoning_steps,
            "is_final": True,
        }, _stream_queue)
        return {
            "events": events,
            "messages": messages,
            "finished": True,
            "analysis_mode": "agent",
            "iteration": iteration,
        }

    _emit_event(events, {"type": "agent_start", "iteration": iteration}, _stream_queue)

    # 构建 LLM 请求消息
    request_messages = [{"role": "system", "content": system_prompt}]
    for msg in messages:
        role = msg.get("role", "user") if isinstance(msg, dict) else getattr(msg, "role", "user")
        content = msg.get("content", "") if isinstance(msg, dict) else getattr(msg, "content", "")
        if role == "system":
            continue
        if role in ("user", "assistant"):
            request_messages.append({"role": role, "content": content})
        elif role == "tool":
            request_messages.append({
                "role": "tool",
                "tool_call_id": msg.get("tool_call_id", ""),
                "content": msg.get("content", ""),
            })
        elif role == "assistant" and msg.get("tool_calls"):
            request_messages.append({
                "role": "assistant",
                "content": msg.get("content"),
                "tool_calls": msg["tool_calls"],
            })

    # 注入计划上下文
    plan = state.get("plan")
    if plan and plan.get("need_plan") and plan.get("steps") and iteration == 1:
        plan_context = "## 执行计划\n请严格按照以下步骤执行：\n"
        for step in plan["steps"]:
            plan_context += f"{step['step']}. {step.get('description', '')}（使用工具: {step.get('action', '')}）\n"
        plan_context += "\n请按计划逐步执行，不要偏离计划。"
        request_messages.append({"role": "user", "content": plan_context})

    # 调用 LLM（带工具流式）
    llm_service = LLMService(llm_config)
    tool_calls_to_execute: List[Dict[str, Any]] = []
    current_response_text = ""
    current_thinking = ""
    has_content = False

    try:
        async for event in llm_service.chat_with_tools_stream(
            request_messages, tools, temperature=llm_config.get("temperature", 0.7), max_tokens=llm_config.get("max_tokens", 4096)
        ):
            if event["type"] == "content":
                has_content = True
                current_response_text += event["content"]
                _emit_event(events, {"type": "content", "content": event["content"], "iteration": iteration}, _stream_queue)
            elif event["type"] == "thinking":
                current_thinking += event["content"]
                _emit_event(events, {"type": "thinking", "content": event["content"], "iteration": iteration}, _stream_queue)
            elif event["type"] == "thinking_end":
                # 推理→内容/工具切换时 LLM 服务自动发出的 thinking_end
                _emit_event(events, {"type": "thinking_end", "iteration": iteration}, _stream_queue)
            elif event["type"] == "tool_calls":
                tool_calls_to_execute = event["tool_calls"]
            elif event["type"] == "stop":
                usage = event.get("usage", {})
                if usage:
                    total_usage["prompt_tokens"] += usage.get("prompt_tokens", 0)
                    total_usage["completion_tokens"] += usage.get("completion_tokens", 0)
                    total_usage["total_tokens"] += usage.get("total_tokens", 0)
            elif event["type"] == "error":
                _emit_event(events, {"type": "error", "content": event["content"]}, _stream_queue)
                _emit_event(events, {"type": "usage", "usage": total_usage}, _stream_queue)
                _emit_event(events, {"type": "done", "analysis_mode": "error"}, _stream_queue)
                return {
                    "events": events,
                    "finished": True,
                    "analysis_mode": "error",
                    "error": event["content"],
                    "iteration": iteration,
                }
    except Exception as e:
        logger.error(f"Executor LLM 调用异常: {e}")
        _emit_event(events, {"type": "error", "content": f"LLM 调用异常: {str(e)}"}, _stream_queue)
        _emit_event(events, {"type": "done", "analysis_mode": "error"}, _stream_queue)
        return {
            "events": events,
            "finished": True,
            "analysis_mode": "error",
            "error": str(e),
            "iteration": iteration,
        }

    # 本轮有文本输出
    if has_content:
        _emit_event(events, {"type": "content_end", "iteration": iteration}, _stream_queue)

    # 思考结束（兜底：如果 LLM 流中未发出 thinking_end，在此补发）
    # LLM 服务通常在 reasoning→content 切换时自动发 thinking_end，
    # 但部分模型（如无 reasoning_content 的普通模型）不会发，此时无需补发
    if current_thinking and not any(e.get("type") == "thinking_end" for e in events):
        _emit_event(events, {"type": "thinking_end", "iteration": iteration}, _stream_queue)

    # 无工具调用 → 检查是否完成或需要自愈
    if not tool_calls_to_execute:
        retry_count = state.get("retry_count", 0)
        has_executed_tools = state.get("has_executed_tools", False)
        max_retries = 2

        # 自愈检测：本轮有内容但无工具调用，且文本中含未执行意图 → 触发自愈
        # 注意：不再限制 not has_executed_tools，因为前几轮可能已执行过查询等工具，
        # 但本轮 LLM 声称要创建/修改却没实际调用工具，也应自愈
        if has_content and retry_count < max_retries:
            if _detect_unexecuted_tool_intent(current_response_text):
                _emit_event(events, {"type": "self_heal", "retry": retry_count + 1, "max_retries": max_retries}, _stream_queue)
                # 追加 assistant + user 提示，继续循环
                new_messages = list(messages)
                if current_response_text:
                    new_messages.append({"role": "assistant", "content": current_response_text})
                new_messages.append({
                    "role": "user",
                    "content": "请直接调用工具完成上述操作，不要只输出说明或计划。"
                })
                return {
                    "events": events,
                    "messages": new_messages,
                    "current_response_text": current_response_text,
                    "current_thinking": current_thinking,
                    "retry_count": retry_count + 1,
                    "iteration": iteration,
                    "finished": False,
                }

        # 真正完成
        analysis_mode = "agent" if has_executed_tools else "single"

        # 无内容且无工具 → LLM 可能不支持 tool_calling，降级
        if not has_content and not has_executed_tools:
            _emit_event(events, {"type": "degrade", "reason": "LLM 可能不支持 tool_calling"}, _stream_queue)
            # 降级为不带工具的单次调用
            try:
                async for event in llm_service.chat_stream(request_messages):
                    if event["type"] == "content":
                        _emit_event(events, {"type": "content", "content": event["content"]}, _stream_queue)
                    elif event["type"] == "stop":
                        break
            except Exception:
                pass

        _emit_event(events, {"type": "usage", "usage": total_usage}, _stream_queue)
        _emit_event(events, {
            "type": "done",
            "analysis_mode": analysis_mode,
            "reasoning_steps": state.get("reasoning_steps", []) + new_reasoning_steps,
            "is_final": True,
        })
        return {
            "events": events,
            "messages": messages,
            "current_response_text": current_response_text,
            "current_thinking": current_thinking,
            "finished": True,
            "analysis_mode": analysis_mode,
            "total_usage": total_usage,
            "iteration": iteration,
        }

    # ===== 有工具调用 → 并行执行 =====
    events.extend(await _execute_tools_parallel(
        tool_calls_to_execute, new_tool_results, new_reasoning_steps, iteration, user, _stream_queue
    ))

    # 构建 assistant 消息（含 tool_calls）追加到 messages
    assistant_msg = {
        "role": "assistant",
        "content": current_response_text or None,
        "tool_calls": [
            {
                "id": tc["id"],
                "type": "function",
                "function": {
                    "name": tc["function"]["name"],
                    "arguments": (
                        json.dumps(tc["function"]["arguments"], ensure_ascii=False)
                        if isinstance(tc["function"]["arguments"], dict)
                        else tc["function"]["arguments"]
                    ),
                },
            }
            for tc in tool_calls_to_execute
        ],
    }
    new_messages = list(messages)
    new_messages.append(assistant_msg)

    # 追加 tool 结果消息
    for tc in tool_calls_to_execute:
        tc_id = tc["id"]
        # 从本轮新增的 tool_results 中查找对应结果
        result_str = "工具执行中"
        for tr in new_tool_results:
            if tr.get("tool_call_id") == tc_id:
                if tr.get("error"):
                    result_str = f"工具执行失败: {tr['error']}"
                else:
                    result_str = json.dumps(tr.get("result"), ensure_ascii=False, default=str)
                break
        new_messages.append({
            "role": "tool",
            "tool_call_id": tc_id,
            "content": result_str,
        })

    return {
        "events": events,
        "messages": new_messages,
        "tool_results": new_tool_results,
        "reasoning_steps": new_reasoning_steps,
        "has_executed_tools": True,
        "current_tool_calls": tool_calls_to_execute,
        "current_response_text": current_response_text,
        "current_thinking": current_thinking,
        "total_usage": total_usage,
        "iteration": iteration,
        "retry_count": 0,
        "finished": False,
    }


async def _execute_tools_parallel(
    tool_calls: List[Dict[str, Any]],
    tool_results: List[Dict[str, Any]],
    reasoning_steps: List[Dict[str, Any]],
    iteration: int,
    user,
    _stream_queue: Optional[asyncio.Queue] = None,
) -> List[Dict[str, Any]]:
    """
    并行执行所有工具调用（asyncio.gather）
    替代原串行 for 循环，提升多工具场景性能

    返回：SSE 事件列表（tool_call + tool_result 事件）
    """
    # 获取共享的 ToolRegistry
    from ..agent_service import get_agent_service
    agent_service = get_agent_service()
    tool_registry = agent_service.tool_registry

    events: List[Dict[str, Any]] = []

    # 先产出所有 tool_call 事件
    for tc in tool_calls:
        _emit_event(events, {
            "type": "tool_call",
            "tool_name": tc["function"]["name"],
            "tool_args": tc["function"]["arguments"],
            "tool_call_id": tc["id"],
        }, _stream_queue)

    # 定义单个工具执行协程
    async def _exec_one(tc: Dict[str, Any]) -> Dict[str, Any]:
        func_name = tc["function"]["name"]
        func_args = tc["function"]["arguments"]
        tool_call_id = tc["id"]

        try:
            result = await tool_registry.execute_tool(func_name, func_args, user)
            is_error = isinstance(result, dict) and "error" in result
            return {
                "tool_call_id": tool_call_id,
                "tool_name": func_name,
                "tool_args": func_args,
                "result": result if not is_error else None,
                "error": result.get("error") if is_error else None,
            }
        except Exception as e:
            return {
                "tool_call_id": tool_call_id,
                "tool_name": func_name,
                "tool_args": func_args,
                "result": None,
                "error": str(e),
            }

    # 并行执行所有工具，每个工具完成即发 tool_result 事件到 Queue（实时流式）
    # 不再等全部完成后才统一发结果，改为逐个完成逐个推送
    async def _exec_one_and_emit(tc: Dict[str, Any]) -> Dict[str, Any]:
        """执行单个工具，完成后立即产出 tool_result 事件到 Queue"""
        result_record = await _exec_one(tc)
        tool_call_id = tc["id"]
        func_name = tc["function"]["name"]
        func_args = tc["function"]["arguments"]

        tool_results.append(result_record)

        # 记录推理步骤
        result_str = ""
        if result_record.get("error"):
            result_str = f"工具执行失败: {result_record['error']}"
        else:
            result_str = json.dumps(result_record.get("result"), ensure_ascii=False, default=str)

        reasoning_steps.append({
            "step": iteration,
            "tool": func_name,
            "input": func_args if isinstance(func_args, dict) else str(func_args),
            "output": result_str[:500],
        })

        # 产出 tool_result 事件（立即推送到 Queue，前端实时可见）
        _emit_event(events, {
            "type": "tool_result",
            "tool_call_id": tool_call_id,
            "tool_name": func_name,
            "result": result_record.get("result"),
            "error": result_record.get("error"),
        }, _stream_queue)

        return result_record

    # 并行执行所有工具（gather 等待全部完成以便构建 messages，
    # 但 tool_result 事件在各自完成时已实时推送到 Queue）
    await asyncio.gather(*[_exec_one_and_emit(tc) for tc in tool_calls], return_exceptions=False)

    return events


async def _call_llm_stream_simple(
    llm_service: LLMService,
    messages: List[Dict],
    system_prompt: str,
    iteration: int,
    _stream_queue: Optional[asyncio.Queue] = None,
):
    """简单流式 LLM 调用（无工具），用于总结降级"""
    request_messages = [{"role": "system", "content": system_prompt}] + [
        m for m in messages if m.get("role") in ("user", "assistant", "tool")
    ]
    events = []
    full_text = ""
    async for event in llm_service.chat_stream(request_messages):
        if event["type"] == "content":
            full_text += event["content"]
            _emit_event(events, {"type": "content", "content": event["content"], "iteration": iteration}, _stream_queue)
        elif event["type"] == "thinking":
            _emit_event(events, {"type": "thinking", "content": event["content"], "iteration": iteration}, _stream_queue)
        elif event["type"] == "thinking_end":
            _emit_event(events, {"type": "thinking_end", "iteration": iteration}, _stream_queue)
        elif event["type"] == "stop":
            break
    return events, full_text, None


def _detect_unexecuted_tool_intent(text: str) -> bool:
    """检测 LLM 是否口头说要执行但未实际调用工具"""
    return bool(_INTENT_PATTERN.search(text))


# ============================================================
# 节点 4：Reflector（结果反思 + 错误恢复 + 循环控制）
# ============================================================
async def reflector_node(state: AgentState) -> Dict[str, Any]:
    """
    反思节点：
    1. 检查是否有工具错误 → 决定是否重试
    2. 检查是否达到最大迭代 → 强制结束
    3. 正常情况 → 回到 Executor 继续循环

    通过返回 finished=True 或 False 控制条件边走向。
    """
    events: List[Dict[str, Any]] = []

    if state.get("error"):
        return {"events": events, "finished": True}

    if state.get("cancelled"):
        return {"events": events, "finished": True}

    if state.get("finished"):
        return {"events": events, "finished": True}

    # 检查最近一轮工具是否有错误
    tool_results = state.get("tool_results", [])
    recent_results = tool_results[-len(state.get("current_tool_calls", [])):] if state.get("current_tool_calls") else []

    error_count = sum(1 for r in recent_results if r.get("error"))

    if error_count > 0:
        events.append({
            "type": "reflection",
            "error_count": error_count,
            "decision": "retry",
        })
        # 工具错误不自动重试（避免无限循环），让 LLM 在下一轮自行决策
        # 这里只是记录，继续循环让 LLM 看到错误后调整策略
    else:
        events.append({
            "type": "reflection",
            "error_count": 0,
            "decision": "continue",
        })

    # 继续循环
    return {"events": events, "finished": False}
