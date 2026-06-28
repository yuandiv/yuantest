# -*- coding: utf-8 -*-
"""
LangGraph 驱动的 Agent
基于 LangGraph StateGraph 替代原 BaseAgent.call_llm_with_agent_loop
保留 BaseAgent 的 prompt 构建逻辑，将执行循环交给 LangGraph 图

核心改进：
1. Plan-Execute 真正分离（planner 节点独立生成计划）
2. 工具并行执行（asyncio.gather 替代串行 for 循环）
3. 状态持久化（AsyncSqliteSaver，thread_id=conversation_id）
4. Human-in-the-loop（interrupt_before，危险操作暂停等待确认）
5. 中断恢复（checkpointer 自动保存，重连可续跑）
6. 逐 token 流式（asyncio.Queue 实时推送，避免批量延迟）
"""

import asyncio
import json
import logging
import time
from typing import AsyncGenerator, Optional

from .agents.generic_agent import GenericAgent
from .graph.graph_builder import get_compiled_graph
from .graph.state import AgentState
from .memory_service import memory_service
from .trace_collector import TraceCollector
from .utils import sse_format

logger = logging.getLogger(__name__)


class LangGraphAgent(GenericAgent):
    """
    LangGraph 驱动的智能体

    继承 GenericAgent（复用 DB 配置驱动的 get_system_prompt / get_tool_names /
    get_dynamic_context），重写 call_llm_with_agent_loop，将执行逻辑交给 LangGraph StateGraph。

    核心改进（相对原 GenericAgent）：
    1. Plan-Execute 真正分离（planner 节点独立生成计划，原版 _should_plan 默认 False）
    2. 工具并行执行（asyncio.gather 替代串行 for 循环）
    3. 状态持久化（AsyncSqliteSaver，thread_id=conversation_id，支持中断恢复）
    4. Human-in-the-loop（interrupt_before，危险操作暂停等待确认）
    5. 逐 token 流式（asyncio.Queue 实时推送事件到前端）
    """

    async def call_llm_with_agent_loop(
        self,
        messages: list,
        user=None,
        temperature: float = None,
        max_tokens: int = None,
    ) -> AsyncGenerator:
        """
        LangGraph 驱动的 Agent Loop（替代 BaseAgent 原版）

        流程：
        1. 构建 system prompt 和工具定义
        2. 初始化 AgentState
        3. 启动 graph.astream 作为后台任务
        4. 从 asyncio.Queue 中逐事件消费 yield（实时流式）
        5. graph.astream 只负责驱动图执行和获取 state 更新
        """
        # 构建系统提示词
        # 长期记忆：在构建 system prompt 之前，检索用户相关记忆并注入 config
        try:
            if user:
                user_query = ""
                if messages:
                    last_msg = messages[-1]
                    user_query = (last_msg.get("content", "") if isinstance(last_msg, dict)
                                  else getattr(last_msg, "content", ""))[:200]
                if user_query:
                    db_config = getattr(self, "_db_config", None)
                    memories = await memory_service.search_relevant(
                        query=user_query,
                        user=user,
                        agent_config=db_config,
                    )
                    if memories:
                        memory_context = memory_service.format_memory_context(memories)
                        self.config["memory_context"] = memory_context
                        # 通知前端记忆已加载
                        yield sse_format({
                            "type": "memory_loaded",
                            "count": len(memories),
                            "memories": [
                                {"type": m["memory_type"], "content": m["content"][:100]}
                                for m in memories
                            ],
                        })
        except Exception as e:
            logger.debug(f"长期记忆检索跳过: {e}")

        system_prompt = await self.build_system_prompt(user, include_examples=True)
        tools = self.get_tools_definition()

        # 如果没有工具定义，降级为普通流式调用（与原逻辑一致）
        if not tools:
            async for chunk in self.call_llm_stream(
                messages, temperature=temperature, max_tokens=max_tokens, user=user
            ):
                yield chunk
            return

        yield sse_format({"type": "agent_start", "agent_name": self.__class__.__name__, "engine": "langgraph"})

        # 合并 config
        config = dict(self.config)
        if temperature is not None:
            config["temperature"] = temperature
        if max_tokens is not None:
            config["max_tokens"] = max_tokens

        # 可观测性：创建 TraceCollector
        collector = TraceCollector(
            conversation_id=config.get("conversation_id"),
            agent_config=getattr(self, "_db_config", None),
        )

        # 初始化状态
        # 将 messages 标准化为 dict 列表（LangGraph 需要 dict 格式）
        normalized_messages = []
        for msg in messages:
            if isinstance(msg, dict):
                normalized_messages.append(msg)
            else:
                normalized_messages.append({
                    "role": getattr(msg, "role", "user"),
                    "content": getattr(msg, "content", ""),
                })

        initial_state: AgentState = {
            "messages": normalized_messages,
            "system_prompt": system_prompt,
            "tools_definition": tools,
            "config": config,
            "plan": None,
            "need_planning": False,
            "plan_confirmed": False,
            "iteration": 0,
            "max_iterations": self.get_max_iterations(),
            "current_tool_calls": [],
            "current_response_text": "",
            "current_thinking": "",
            "has_executed_tools": False,
            "tool_results": [],
            "reasoning_steps": [],
            "retry_count": 0,
            "total_usage": {"prompt_tokens": 0, "completion_tokens": 0, "total_tokens": 0},
            "error": None,
            "cancelled": self._cancel_event.is_set() if self._cancel_event else False,
            "events": [],
            "finished": False,
            "analysis_mode": "",
        }

        # LangGraph 配置
        thread_id = config.get("conversation_id") or config.get("thread_id") or f"agent-{id(self)}"

        # 流式事件实时推送队列
        # 核心机制：executor_node 在 LLM 流式过程中，通过 _emit_event 将每个增量事件
        # 同时放入 events[] 列表（供 state 返回）和 asyncio.Queue（实时推送）。
        # 外层从 Queue 中逐事件消费 yield，恢复逐 token 流式体验。
        # graph.astream 只用于驱动图执行和获取 state 更新（finished、total_usage 等），
        # 不再从其 state_increment 的 events 中 yield（那是批量推送，不实时）。
        _stream_queue: asyncio.Queue = asyncio.Queue()

        graph_config = {"configurable": {"thread_id": thread_id, "user": user, "_stream_queue": _stream_queue}}

        # 记录已从 Queue yield 的事件数量，避免 graph.astream 推出的 events 重复 yield
        _yielded_count = 0

        try:
            graph = get_compiled_graph()

            # 后台运行 graph.astream，只用于驱动图执行和获取 state 更新
            async def _run_graph():
                """后台运行 LangGraph 图，获取 state 更新但不 yield 事件"""
                async for state_update in graph.astream(
                    initial_state,
                    config=graph_config,
                    stream_mode="updates",
                ):
                    # 取消检查
                    if self._cancel_event and self._cancel_event.is_set():
                        _stream_queue.put_nowait({"type": "usage", "usage": collector.get_total_usage()})
                        _stream_queue.put_nowait({"type": "done", "analysis_mode": "cancelled"})
                        _stream_queue.put_nowait(None)  # 结束信号
                        return

                    # state_update 是 {node_name: state_increment}
                    for node_name, node_state in state_update.items():
                        if not isinstance(node_state, dict):
                            continue

                        # 更新累计 usage
                        if "total_usage" in node_state:
                            initial_state["total_usage"] = node_state["total_usage"]

                        # 节点完成后，events 中的事件已在执行过程中通过 Queue 实时推送。
                        # 但 Queue 可能遗漏了一些未被 _emit_event 推送的事件
                        # （如非 executor 节点的 router/plan/reflection 等低频事件，
                        # 它们没有 _stream_queue 参数，只走 events 列表）。
                        # 这里将 events 中未被 Queue 推送过的事件补充到 Queue。
                        events = node_state.get("events", [])
                        for i, event in enumerate(events):
                            # 用序号判断：前 _yielded_count 个事件已从 Queue yield，
                            # 后续事件是补充的（如非 executor 节点的事件）
                            # 但更可靠的方式：给每个事件加 _queue_pushed 标记
                            if not event.get("_queue_pushed"):
                                _stream_queue.put_nowait(event)

                        # 节点标记完成，发送结束信号
                        if node_state.get("finished"):
                            _stream_queue.put_nowait(None)  # 结束信号
                            return

                # 图正常走到 END，发送结束信号
                _stream_queue.put_nowait(None)

            # 启动 graph.astream 后台任务
            graph_task = asyncio.create_task(_run_graph())

            # 从 Queue 中逐事件消费 yield（实时流式推送）
            while True:
                try:
                    event = await asyncio.wait_for(_stream_queue.get(), timeout=0.05)
                except asyncio.TimeoutError:
                    # Queue 暂时为空，检查图任务是否已完成
                    if graph_task.done():
                        # 消费 Queue 中剩余事件
                        while not _stream_queue.empty():
                            try:
                                event = _stream_queue.get_nowait()
                                if event is None:
                                    continue
                                _collect_trace_from_event(collector, event, "")
                                clean_event = {k: v for k, v in event.items() if not k.startswith("_")}
                                yield sse_format(clean_event)
                            except asyncio.QueueEmpty:
                                break
                        break
                    continue

                if event is None:
                    # 结束信号 — 消费 Queue 中剩余事件
                    while not _stream_queue.empty():
                        try:
                            remaining = _stream_queue.get_nowait()
                            if remaining is None:
                                continue
                            _collect_trace_from_event(collector, remaining, "")
                            clean_remaining = {k: v for k, v in remaining.items() if not k.startswith("_")}
                            yield sse_format(clean_remaining)
                        except asyncio.QueueEmpty:
                            break
                    break

                # 可观测性：从事件中提取 trace 数据（使用原始 dict，保留 _queue_pushed 标记）
                _collect_trace_from_event(collector, event, "")

                # 创建前端输出副本：去除内部标记（_queue_pushed 等），不修改原始 dict
                # 原始 dict 被 _run_graph() 引用，若 pop 会导致标记丢失 → 事件重复推入 Queue
                clean_event = {k: v for k, v in event.items() if not k.startswith("_")}
                yield sse_format(clean_event)

            # 等待图任务完成（确保状态持久化）
            try:
                await graph_task
            except Exception as e:
                logger.error(f"图执行后台任务异常: {e}")

            yield sse_format({"type": "agent_end", "agent_name": self.__class__.__name__})

        except Exception as e:
            logger.error(f"LangGraph 执行异常，降级为单次调用: {e}", exc_info=True)
            yield sse_format({
                "type": "error",
                "content": f"智能体执行异常，已降级为单次调用: {str(e)}",
            })
            # 降级为单次流式调用
            async for chunk in self.call_llm_stream(
                messages, temperature=temperature, max_tokens=max_tokens, user=user
            ):
                yield chunk
            yield sse_format({"type": "agent_end", "agent_name": self.__class__.__name__})
        finally:
            # 可观测性：无论成功/失败/取消，都 flush trace 到数据库
            total_usage = collector.get_total_usage()
            yield sse_format({
                "type": "trace_summary",
                "request_id": collector.request_id,
                "trace_count": len(collector.records),
                "total_duration_ms": collector.get_total_duration_ms(),
                "total_usage": total_usage,
            })
            await collector.flush()


def _collect_trace_from_event(collector: TraceCollector, event: dict, node_name: str):
    """
    P2 可观测性：从 SSE 事件中提取 trace 数据

    根据事件类型调用 collector 对应的 record 方法：
    - router 事件 → record_routing
    - plan 事件 → record_planning
    - tool_call/tool_result 事件 → record_tool_call
    - knowledge_retrieval 事件 → record_retrieval
    - done 事件 → record_llm_call（从 total_usage 提取）
    - reflection 事件 → record_reflection
    """
    event_type = event.get("type", "")
    iteration = event.get("iteration")

    try:
        if event_type == "router":
            collector.record_routing(
                user_message="",
                need_planning=event.get("need_planning", False),
            )
        elif event_type == "plan":
            collector.record_planning(
                plan=event.get("steps"),
                need_plan=True,
            )
        elif event_type == "tool_call":
            collector.record_tool_call(
                tool_name=event.get("tool_name", ""),
                tool_args=event.get("tool_args"),
                iteration=iteration,
                node_name=node_name,
            )
        elif event_type == "tool_result":
            pass
        elif event_type == "knowledge_retrieval":
            collector.record_retrieval(
                query="",
                result_count=event.get("total", 0),
                retrieval_method=event.get("retrieval_method", "hybrid"),
                node_name=node_name,
            )
        elif event_type == "reflection":
            collector.record_reflection(
                error_count=event.get("error_count", 0),
                decision=event.get("decision", "continue"),
                iteration=iteration,
            )
        elif event_type == "done":
            pass
        elif event_type == "usage":
            usage = event.get("usage", {})
            if usage and usage.get("total_tokens", 0) > 0:
                collector.record_llm_call(
                    node_name=node_name,
                    iteration=iteration,
                    output_summary="",
                    usage=usage,
                    model=collector.agent_config.name if collector.agent_config else "",
                )
    except Exception as e:
        logger.debug(f"Trace 收集异常（不影响主流程）: {e}")
