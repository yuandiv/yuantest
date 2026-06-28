# -*- coding: utf-8 -*-
"""
P2 可观测性：Trace 收集器

在 LangGraph Agent 执行过程中收集每次操作的 trace 数据：
- LLM 调用（input/output/latency/token）
- 工具调用（工具名/参数/结果/耗时）
- 知识库检索（query/结果数/耗时）
- 计划生成/反思/路由

用法：
    collector = TraceCollector(request_id, conversation_id, agent_config)
    collector.record_llm_call(...)
    collector.record_tool_call(...)
    await collector.flush()  # 批量写入数据库

设计要点：
1. 收集与写入分离：执行过程中只收集到内存，执行结束后批量写入
2. 不阻塞主流程：flush 失败只记日志，不影响 Agent 执行
3. 自动序号：record_xxx 自动分配递增 seq
4. 内容摘要：input/output 截取前500字符，避免表膨胀
"""

import logging
import time
import uuid
from dataclasses import dataclass, field
from typing import Any, Dict, List, Optional

from asgiref.sync import sync_to_async

logger = logging.getLogger(__name__)

# 摘要最大长度
SUMMARY_MAX_LENGTH = 500


def _truncate(text: Any, max_len: int = SUMMARY_MAX_LENGTH) -> str:
    """截断文本到指定长度"""
    if not text:
        return ""
    s = str(text)
    return s[:max_len] + "..." if len(s) > max_len else s


@dataclass
class TraceRecord:
    """单条 trace 记录（内存中，flush 时写入数据库）"""
    request_id: str
    seq: int
    trace_type: str
    node_name: str = ""
    iteration: Optional[int] = None
    input_summary: str = ""
    output_summary: str = ""
    duration_ms: int = 0
    status: str = "success"
    error_message: str = ""
    prompt_tokens: int = 0
    completion_tokens: int = 0
    total_tokens: int = 0
    metadata: Dict[str, Any] = field(default_factory=dict)


class TraceCollector:
    """Trace 收集器"""

    def __init__(
        self,
        request_id: Optional[str] = None,
        conversation_id: Optional[str] = None,
        agent_config=None,
    ):
        self.request_id = request_id or str(uuid.uuid4())
        self.conversation_id = conversation_id
        self.agent_config = agent_config
        self._records: List[TraceRecord] = []
        self._seq = 0
        self._start_time = time.time()

    def _next_seq(self) -> int:
        """获取下一个序号"""
        self._seq += 1
        return self._seq

    def record_llm_call(
        self,
        node_name: str = "",
        iteration: Optional[int] = None,
        input_messages: Any = None,
        output_text: str = "",
        duration_ms: int = 0,
        usage: Optional[Dict] = None,
        model: str = "",
        status: str = "success",
        error_message: str = "",
    ):
        """记录一次 LLM 调用"""
        usage = usage or {}
        self._records.append(TraceRecord(
            request_id=self.request_id,
            seq=self._next_seq(),
            trace_type="llm_call",
            node_name=node_name,
            iteration=iteration,
            input_summary=_truncate(input_messages),
            output_summary=_truncate(output_text),
            duration_ms=duration_ms,
            status=status,
            error_message=error_message,
            prompt_tokens=usage.get("prompt_tokens", 0),
            completion_tokens=usage.get("completion_tokens", 0),
            total_tokens=usage.get("total_tokens", 0),
            metadata={"model": model} if model else {},
        ))

    def record_tool_call(
        self,
        tool_name: str,
        tool_args: Any = None,
        tool_result: Any = None,
        duration_ms: int = 0,
        iteration: Optional[int] = None,
        node_name: str = "executor",
        status: str = "success",
        error_message: str = "",
    ):
        """记录一次工具调用"""
        self._records.append(TraceRecord(
            request_id=self.request_id,
            seq=self._next_seq(),
            trace_type="tool_call",
            node_name=node_name,
            iteration=iteration,
            input_summary=_truncate(tool_args),
            output_summary=_truncate(tool_result),
            duration_ms=duration_ms,
            status=status,
            error_message=error_message,
            metadata={"tool_name": tool_name},
        ))

    def record_retrieval(
        self,
        query: str,
        result_count: int = 0,
        duration_ms: int = 0,
        knowledge_base_ids: Optional[List[str]] = None,
        retrieval_method: str = "hybrid",
        node_name: str = "executor",
    ):
        """记录一次知识库检索"""
        self._records.append(TraceRecord(
            request_id=self.request_id,
            seq=self._next_seq(),
            trace_type="retrieval",
            node_name=node_name,
            input_summary=_truncate(query),
            output_summary=f"检索到 {result_count} 条结果",
            duration_ms=duration_ms,
            metadata={
                "result_count": result_count,
                "knowledge_base_ids": knowledge_base_ids or [],
                "retrieval_method": retrieval_method,
            },
        ))

    def record_planning(
        self,
        user_message: str = "",
        plan: Any = None,
        duration_ms: int = 0,
        need_plan: bool = False,
    ):
        """记录计划生成"""
        self._records.append(TraceRecord(
            request_id=self.request_id,
            seq=self._next_seq(),
            trace_type="planning",
            node_name="planner",
            input_summary=_truncate(user_message),
            output_summary=_truncate(plan),
            duration_ms=duration_ms,
            metadata={"need_plan": need_plan},
        ))

    def record_routing(
        self,
        user_message: str = "",
        need_planning: bool = False,
        duration_ms: int = 0,
    ):
        """记录路由判断"""
        self._records.append(TraceRecord(
            request_id=self.request_id,
            seq=self._next_seq(),
            trace_type="routing",
            node_name="router",
            input_summary=_truncate(user_message),
            output_summary=f"need_planning={need_planning}",
            duration_ms=duration_ms,
            metadata={"need_planning": need_planning},
        ))

    def record_reflection(
        self,
        error_count: int = 0,
        decision: str = "continue",
        duration_ms: int = 0,
        iteration: Optional[int] = None,
    ):
        """记录结果反思"""
        self._records.append(TraceRecord(
            request_id=self.request_id,
            seq=self._next_seq(),
            trace_type="reflection",
            node_name="reflector",
            iteration=iteration,
            output_summary=f"error_count={error_count}, decision={decision}",
            duration_ms=duration_ms,
            metadata={"error_count": error_count, "decision": decision},
        ))

    def get_total_usage(self) -> Dict[str, int]:
        """获取所有 LLM 调用的累计 token 用量"""
        total = {"prompt_tokens": 0, "completion_tokens": 0, "total_tokens": 0}
        for r in self._records:
            if r.trace_type == "llm_call":
                total["prompt_tokens"] += r.prompt_tokens
                total["completion_tokens"] += r.completion_tokens
                total["total_tokens"] += r.total_tokens
        return total

    def get_total_duration_ms(self) -> int:
        """获取总耗时（从 collector 创建到现在）"""
        return int((time.time() - self._start_time) * 1000)

    @property
    def records(self) -> List[TraceRecord]:
        """获取所有 trace 记录（只读）"""
        return list(self._records)

    async def flush(self):
        """
        批量写入所有 trace 记录到数据库

        失败只记日志，不抛异常，不影响主流程
        """
        if not self._records:
            return

        try:
            from .models import AiTrace
            from django.db import transaction

            traces_to_create = []
            for r in self._records:
                traces_to_create.append(AiTrace(
                    conversation_id=self.conversation_id,
                    request_id=r.request_id,
                    seq=r.seq,
                    trace_type=r.trace_type,
                    node_name=r.node_name,
                    iteration=r.iteration,
                    input_summary=r.input_summary,
                    output_summary=r.output_summary,
                    duration_ms=r.duration_ms,
                    status=r.status,
                    error_message=r.error_message,
                    prompt_tokens=r.prompt_tokens,
                    completion_tokens=r.completion_tokens,
                    total_tokens=r.total_tokens,
                    metadata=r.metadata,
                    agent_config=self.agent_config,
                ))

            await sync_to_async(lambda: transaction.on_commit(lambda: None))()
            await sync_to_async(AiTrace.objects.bulk_create)(traces_to_create)
            logger.info(f"Trace 写入完成: request_id={self.request_id}, 记录数={len(traces_to_create)}")
        except Exception as e:
            logger.error(f"Trace 写入失败（不影响主流程）: {e}", exc_info=True)
