# -*- coding: utf-8 -*-
"""
BaseAgent 基类
所有智能体的抽象基类，封装 LLM 调用和 Agent Loop（ReAct 推理模式）
使用异步生成器，配合 httpx 异步客户端
"""

import asyncio
import json
import logging
import re
from abc import ABC, abstractmethod
from typing import AsyncGenerator, List, Optional

from .llm_service import LLMService
from .tool_registry import ToolRegistry
from .utils import sse_format, strip_think_tags

logger = logging.getLogger(__name__)

# Agent Loop 默认最大循环次数
DEFAULT_MAX_AGENT_LOOP_ITERATIONS = 10

# 检测 LLM 口头说要做但未实际调用工具的文本模式
_INTENT_PATTERN = re.compile(
    r'(?:我[先需]|让我先|需要先|先[来去]).{0,10}(?:查询|查找|获取|查看|搜索|核实|检查|检索|确认|查一[下回]|看看)',
    re.IGNORECASE,
)


class BaseAgent(ABC):
    """
    智能体基类

    提供两种核心调用模式：
    1. call_llm — 单次 LLM 调用
    2. call_llm_with_agent_loop — Agent Loop 多轮推理（ReAct 模式）
    """

    def __init__(self, tool_registry: ToolRegistry, config: dict = None):
        self.tool_registry = tool_registry
        self.config = config or {}
        self._llm_service = LLMService(config)
        self._cancel_event = None

    def get_max_iterations(self) -> int:
        """返回 Agent Loop 最大迭代次数，优先从 config 读取，子类可覆盖"""
        config_val = self.config.get("max_iterations")
        if config_val is not None:
            return int(config_val)
        return DEFAULT_MAX_AGENT_LOOP_ITERATIONS

    @abstractmethod
    def get_system_prompt(self) -> str:
        """返回智能体的系统提示词"""
        pass

    def get_tool_names(self) -> Optional[List[str]]:
        """
        返回此智能体可用的工具名称列表
        None 表示使用所有已注册工具
        """
        return None

    def get_tools_definition(self) -> Optional[list]:
        """获取此智能体可用的工具定义"""
        tool_names = self.get_tool_names()
        if tool_names is not None:
            return self.tool_registry.get_tools_definition(tool_names)
        return self.tool_registry.get_tools_definition()

    def update_config(self, config: dict):
        """更新 LLM 配置"""
        self.config = config
        self._llm_service = LLMService(config)

    async def get_dynamic_context(self, user=None) -> str:
        """
        获取动态上下文（预获取关键数据注入 system prompt）
        子类可覆盖此方法，提供特定于智能体的动态数据
        """
        return ""

    async def build_system_prompt(self, user=None, include_examples=True) -> str:
        """构建完整的系统提示词（含动态工具描述、上下文、Skill 提示和知识库上下文）

        Args:
            user: 当前用户
            include_examples: 是否包含示例/规则等静态内容（仅在首轮对话时发送）
        """
        base_prompt = self.get_system_prompt()
        # 当不是首轮时，裁剪掉示例等静态内容，缩短上下文
        if not include_examples:
            # 在 ## 示例 处截断，保留前面的核心角色和规则
            split_marker = "## 示例"
            if split_marker in base_prompt:
                base_prompt = base_prompt[:base_prompt.index(split_marker)].rstrip()
            # 同样截断其他可选节
            for marker in ["## 回复格式", "## 输出格式"]:
                if marker in base_prompt:
                    base_prompt = base_prompt[:base_prompt.index(marker)].rstrip()
        tools = self.get_tools_definition()
        if tools:
            # 收集基础提示词中未提及的工具
            extra_tools = [t for t in tools if t["function"]["name"] not in base_prompt]
            if extra_tools:
                tool_descriptions = "\n".join(
                    f"- **{t['function']['name']}** — {t['function']['description']}"
                    for t in extra_tools
                )
                base_prompt += f"\n\n## 额外可用工具\n\n{tool_descriptions}"

        # 注入系统环境信息
        from django.conf import settings
        env_info_parts = []
        api_base = getattr(settings, "API_BASE_URL", "")
        if api_base:
            env_info_parts.append(f"- 后端 API 基地址: {api_base}")
            env_info_parts.append(f"- API 文档（Swagger UI）: {api_base}/")
            env_info_parts.append(f"- API 文档（ReDoc）: {api_base}/redoc/")
            env_info_parts.append(f"- OpenAPI Schema: {api_base}/schema/")
        frontend_base = getattr(settings, "FRONTEND_BASE_URL", "")
        if frontend_base:
            env_info_parts.append(f"- 前端页面地址: {frontend_base}")
        if env_info_parts:
            base_prompt += "\n\n## 系统环境信息\n\n以下是当前部署的系统地址，引用 URL 时必须使用这些地址，不要编造：\n" + "\n".join(
                env_info_parts
            )

        # 注入动态上下文
        dynamic_context = await self.get_dynamic_context(user)
        if dynamic_context:
            base_prompt += f"\n\n## 当前系统数据\n\n{dynamic_context}"

        # 注入 Skill 路由提示词
        skill_prompt = self.config.get("skill_prompt", "")
        if skill_prompt:
            base_prompt += f"\n\n{skill_prompt}"

        # 注入知识库上下文
        kb_context = self.config.get("knowledge_context", "")
        if kb_context:
            base_prompt += f"\n\n## 相关知识库内容\n\n以下是从知识库中检索到的与用户问题相关的内容，请参考这些内容回答问题：\n\n{kb_context}"

        return base_prompt

    async def call_llm(
        self, messages: list, temperature: float = None, max_tokens: int = None, user=None
    ) -> dict:
        """
        单次 LLM 调用（非流式）

        Returns:
            dict: {"content": str, "thinking": str, "usage": dict}
        """
        system_prompt = await self.build_system_prompt(user)
        full_messages = self._build_messages(messages, system_prompt)

        return await self._llm_service.chat(
            full_messages,
            temperature=temperature,
            max_tokens=max_tokens,
        )

    async def call_llm_stream(
        self, messages: list, temperature: float = None, max_tokens: int = None, user=None
    ) -> AsyncGenerator:
        """
        单次流式 LLM 调用（无工具）

        Yields:
            str: SSE 格式的事件字符串
        """
        system_prompt = await self.build_system_prompt(user)
        full_messages = self._build_messages(messages, system_prompt)

        async for event in self._llm_service.chat_stream(
            full_messages, temperature=temperature, max_tokens=max_tokens
        ):
            if event["type"] == "content":
                yield sse_format({"type": "content", "content": event["content"]})
            elif event["type"] == "thinking":
                yield sse_format({"type": "thinking", "content": event["content"]})
            elif event["type"] == "error":
                yield sse_format({"type": "error", "content": event["content"]})
            elif event["type"] == "stop":
                yield sse_format({"type": "done"})
            elif event["type"] == "usage":
                yield sse_format({"type": "usage", "usage": event["usage"]})

    async def call_llm_with_agent_loop(
        self,
        messages: list,
        user=None,
        temperature: float = None,
        max_tokens: int = None,
    ) -> AsyncGenerator:
        """
        Agent Loop 多轮推理（ReAct 模式）— 核心方法

        流程：
        1. 发送消息 + 工具定义给 LLM
        2. 如果 LLM 返回 tool_calls -> 执行工具 -> yield tool_call + tool_result -> 追加到消息历史 -> 继续调用 LLM
        3. 如果 LLM 返回文本内容 -> yield content
        4. 循环直到 LLM 不再调用工具（finish_reason=stop）或达到最大循环次数

        Yields:
            str: SSE 格式的事件字符串
        """
        system_prompt = await self.build_system_prompt(user, include_examples=True)
        request_messages = self._build_messages(messages, system_prompt)
        tools = self.get_tools_definition()

        # 如果没有工具定义，降级为普通流式调用
        if not tools:
            async for chunk in self.call_llm_stream(
                messages, temperature=temperature, max_tokens=max_tokens, user=user
            ):
                yield chunk
            return

        yield sse_format({"type": "agent_start", "agent_name": self.__class__.__name__})

        # Plan-Execute 模式：复杂任务先生成计划
        plan = None
        if await self._should_plan(messages[-1].get("content", "") if messages else ""):
            plan = await self._generate_plan(messages, user)
            if plan and plan.get("need_plan") and plan.get("steps"):
                # 通知前端展示计划
                yield sse_format({
                    "type": "plan",
                    "steps": plan["steps"],
                    "reason": plan.get("reason", ""),
                })
                # 将计划注入 request_messages 作为执行指导
                plan_context = "## 执行计划\n请严格按照以下步骤执行：\n"
                for step in plan["steps"]:
                    plan_context += f"{step['step']}. {step.get('description', '')}（使用工具: {step.get('action', '')}）\n"
                plan_context += "\n请按计划逐步执行，不要偏离计划。"
                request_messages.append({"role": "user", "content": plan_context})

        total_usage = {"prompt_tokens": 0, "completion_tokens": 0, "total_tokens": 0}
        reasoning_steps = []
        has_executed_tools = False

        # 工具调用自愈：当 LLM 只输出文字但未实际调用工具时的重试次数
        retry_count = 0
        max_retries = 2

        try:
            iteration = 0
            max_iterations = self.get_max_iterations()

            while iteration < max_iterations:
                iteration += 1
                logger.info(f"Agent Loop 迭代 #{iteration}")

                # 从第二轮开始用精简版 system prompt（去掉示例等静态内容）
                if iteration == 2 and request_messages and request_messages[0].get("role") == "system":
                    short_prompt = await self.build_system_prompt(user, include_examples=False)
                    request_messages[0] = {"role": "system", "content": short_prompt}

                # 取消检查
                if self._cancel_event and self._cancel_event.is_set():
                    logger.info("Agent Loop 被取消")
                    yield sse_format({"type": "usage", "usage": total_usage})
                    yield sse_format({"type": "done", "analysis_mode": "cancelled"})
                    yield sse_format(
                        {"type": "agent_end", "agent_name": self.__class__.__name__}
                    )
                    return

                # 压缩消息历史（控制 token 消耗）
                request_messages = self._compress_message_history(request_messages)

                # 调用 LLM（带工具的流式调用）
                tool_calls_to_execute = []
                has_content = False
                current_response_text = ""

                async for event in self._llm_service.chat_with_tools_stream(
                    request_messages, tools, temperature=temperature, max_tokens=max_tokens
                ):
                    if event["type"] == "content":
                        has_content = True
                        current_response_text += event["content"]
                        yield sse_format({"type": "content", "content": event["content"], "iteration": iteration})

                    elif event["type"] == "thinking":
                        yield sse_format({"type": "thinking", "content": event["content"], "iteration": iteration})

                    elif event["type"] == "tool_calls":
                        tool_calls_to_execute = event["tool_calls"]

                    elif event["type"] == "stop":
                        usage = event.get("usage", {})
                        if usage:
                            total_usage["prompt_tokens"] += usage.get("prompt_tokens", 0)
                            total_usage["completion_tokens"] += usage.get(
                                "completion_tokens", 0
                            )
                            total_usage["total_tokens"] += usage.get("total_tokens", 0)

                    elif event["type"] == "error":
                        yield sse_format({"type": "error", "content": event["content"]})
                        yield sse_format({"type": "usage", "usage": total_usage})
                        yield sse_format({"type": "done", "analysis_mode": "error"})
                        yield sse_format(
                            {"type": "agent_end", "agent_name": self.__class__.__name__}
                        )
                        return

                # 本轮有文本输出，通知前端该段内容结束
                if has_content:
                    yield sse_format({"type": "content_end", "iteration": iteration})

                # 没有工具调用
                if not tool_calls_to_execute:
                    # === 自愈：检测 LLM 只输出文字但未实际调用工具的情况 ===
                    if has_content and not has_executed_tools and retry_count < max_retries:
                        if self._detect_unexecuted_tool_intent(current_response_text):
                            retry_count += 1
                            logger.info(f"检测到未执行的工具意图（重试 #{retry_count}/{max_retries}），继续循环")
                            # 将当前轮次的文本追加到消息历史
                            if current_response_text:
                                request_messages.append({
                                    "role": "assistant",
                                    "content": current_response_text,
                                })
                            # 追加提示：要求实际调用工具
                            request_messages.append({
                                "role": "user",
                                "content": (
                                    "请直接调用工具完成上述操作，不要只输出说明或计划。"
                                    "如果需要查询产品，请调用 query_objects；如果已有系统数据，直接调用 create_objects 或 batch_create 工具执行创建。"
                                ),
                            })
                            # 继续循环，不结束
                            continue
                    # === 自愈结束 ===

                    # 思考结束
                    yield sse_format({"type": "thinking_end", "iteration": iteration})
                    # 检测 LLM 是否不支持 tool_calling（content 也为空）
                    if not has_content:
                        logger.info("LLM 可能不支持 tool_calling，降级为不带工具的单次调用")
                        yield sse_format(
                            {"type": "agent_end", "agent_name": self.__class__.__name__}
                        )
                        async for chunk in self.call_llm_stream(
                            messages, temperature=temperature, max_tokens=max_tokens, user=user
                        ):
                            yield chunk
                        return

                    analysis_mode = "agent" if has_executed_tools else "single"
                    yield sse_format({"type": "usage", "usage": total_usage})
                    yield sse_format({
                        "type": "done",
                        "analysis_mode": analysis_mode,
                        "reasoning_steps": reasoning_steps,
                        "is_final": True,
                    })
                    yield sse_format(
                        {"type": "agent_end", "agent_name": self.__class__.__name__}
                    )
                    return

                # 执行工具调用
                has_executed_tools = True
                # 思考结束（即将执行工具）
                yield sse_format({"type": "thinking_end", "iteration": iteration})
                # 构建 assistant 消息（包含 tool_calls）
                assistant_msg = {
                    "role": "assistant",
                    "content": None,
                    "tool_calls": [
                        {
                            "id": tc["id"],
                            "type": "function",
                            "function": {
                                "name": tc["function"]["name"],
                                "arguments": (
                                    json.dumps(
                                        tc["function"]["arguments"], ensure_ascii=False
                                    )
                                    if isinstance(tc["function"]["arguments"], dict)
                                    else tc["function"]["arguments"]
                                ),
                            },
                        }
                        for tc in tool_calls_to_execute
                    ],
                }
                request_messages.append(assistant_msg)

                # 先通知前端所有即将执行的工具
                for tc in tool_calls_to_execute:
                    yield sse_format(
                        {
                            "type": "tool_call",
                            "tool_name": tc["function"]["name"],
                            "tool_args": tc["function"]["arguments"],
                            "tool_call_id": tc["id"],
                        }
                    )

                # 串行执行所有工具（避免 sync_to_async 线程池竞争导致结果丢失）
                tool_results = []
                for tc in tool_calls_to_execute:
                    try:
                        func_name = tc["function"]["name"]
                        func_args = tc["function"]["arguments"]
                        tool_call_id = tc["id"]
                        result = await self.tool_registry.execute_tool(func_name, func_args, user)
                        tool_results.append((tool_call_id, func_name, func_args, result))
                    except Exception as e:
                        tool_results.append(e)

                # 按原始顺序处理结果（兼容异常情况）
                for i, raw_result in enumerate(tool_results):
                    tc = tool_calls_to_execute[i]
                    tool_call_id = tc["id"]
                    func_name = tc["function"]["name"]
                    func_args = tc["function"]["arguments"]

                    if isinstance(raw_result, Exception):
                        # 工具执行抛出未捕获异常
                        result = {"error": f"工具执行异常: {str(raw_result)}"}
                        result_str = f"工具执行失败: {str(raw_result)}"
                    else:
                        tool_call_id, func_name, func_args, result = raw_result
                        if isinstance(result, dict) and "error" in result:
                            result_str = f"工具执行失败: {result['error']}"
                        else:
                            result_str = json.dumps(result, ensure_ascii=False, default=str)

                    # 记录推理步骤
                    reasoning_steps.append({
                        "step": iteration,
                        "tool": func_name,
                        "input": func_args if isinstance(func_args, dict) else str(func_args),
                        "output": result_str[:500],
                    })

                    # 通知前端工具执行结果
                    yield sse_format(
                        {
                            "type": "tool_result",
                            "tool_call_id": tool_call_id,
                            "tool_name": func_name,
                            "result": result,
                        }
                    )

                    # 将工具结果追加到消息历史
                    request_messages.append(
                        {
                            "role": "tool",
                            "tool_call_id": tool_call_id,
                            "content": result_str,
                        }
                    )

            # 达到最大循环次数，强制生成总结
            logger.warning(f"Agent Loop 达到最大循环次数 {max_iterations}")
            request_messages.append({
                "role": "user",
                "content": "你已达到最大执行次数。请根据以上执行过程，给用户一个明确的总结：已完成什么、未完成什么、建议下一步怎么做。"
            })
            async for event in self._llm_service.chat_stream(request_messages):
                if event["type"] == "content":
                    yield sse_format({"type": "content", "content": event["content"]})
                elif event["type"] == "stop":
                    break
            yield sse_format({"type": "usage", "usage": total_usage})
            yield sse_format({
                "type": "done",
                "analysis_mode": "agent",
                "reasoning_steps": reasoning_steps,
                "is_final": True,
            })
            yield sse_format({"type": "agent_end", "agent_name": self.__class__.__name__})

        except Exception as e:
            # Agent Loop 异常，降级为单次调用
            logger.warning(f"Agent Loop 异常，降级为单次调用: {e}")
            yield sse_format({
                "type": "error",
                "content": f"智能体循环异常，已降级为单次调用: {str(e)}",
            })
            async for chunk in self.call_llm_stream(
                messages, temperature=temperature, max_tokens=max_tokens, user=user
            ):
                yield chunk
            yield sse_format({"type": "agent_end", "agent_name": self.__class__.__name__})

    # 消息历史压缩阈值：tool result 消息超过此数量时触发压缩
    MAX_TOOL_RESULTS_BEFORE_COMPRESS = 6
    # 压缩时保留最近几轮的完整 tool result
    PRESERVE_RECENT_TOOL_RESULTS = 4

    def _compress_message_history(self, messages: list) -> list:
        """
        压缩消息历史中的早期 tool result 消息
        保留最近 PRESERVE_RECENT_TOOL_RESULTS 条完整结果，更早的压缩为摘要
        """
        # 找出所有 tool result 消息的索引
        tool_result_indices = []
        for i, msg in enumerate(messages):
            if msg.get("role") == "tool":
                tool_result_indices.append(i)

        # 未超过阈值，无需压缩
        if len(tool_result_indices) <= self.MAX_TOOL_RESULTS_BEFORE_COMPRESS:
            return messages

        # 需要压缩的早期消息索引（保留最近 PRESERVE_RECENT_TOOL_RESULTS 条）
        preserve_from = tool_result_indices[-self.PRESERVE_RECENT_TOOL_RESULTS]
        indices_to_compress = [i for i in tool_result_indices if i < preserve_from]

        if not indices_to_compress:
            return messages

        # 压缩早期 tool result 消息
        compressed = list(messages)
        for idx in indices_to_compress:
            original_content = compressed[idx].get("content", "")
            # 提取关键信息（前200字符作为摘要）
            summary = original_content[:200] if len(original_content) > 200 else original_content
            compressed[idx] = {
                "role": "tool",
                "tool_call_id": compressed[idx].get("tool_call_id", ""),
                "content": f"[已压缩] {summary}..." if len(original_content) > 200 else f"[已压缩] {summary}",
            }

        return compressed

    async def _should_plan(self, user_message: str) -> bool:
        """
        判断是否需要 Plan-Execute 模式
        简单任务（单次查询、单次创建且上下文充足）直接走 ReAct
        复杂任务（多步骤、多对象操作）走 Plan-Execute
        """
        # 由子类覆盖此方法来控制是否启用 Planning
        return False

    @staticmethod
    def _detect_unexecuted_tool_intent(text: str) -> bool:
        """
        检测 LLM 是否在文本中说"将要执行"但未实际调用工具。

        当 LLM 输出类似"我先查询系统中有哪些产品"的文本时，
        说明它意图调用工具但受限于模型限制（tool_choice='auto' 下
        DeepSeek 等模型经常只输出文字而不返回 tool_calls），
        需要自愈重试。
        """
        return bool(_INTENT_PATTERN.search(text))

    async def _generate_plan(self, messages: list, user=None) -> dict:
        """
        生成任务计划（Plan 阶段）
        调用 LLM 生成结构化的子任务列表，直接返回 plan dict
        """
        plan_prompt = """你是一个任务规划专家。请分析用户的请求，生成一个结构化的执行计划。

输出格式（必须是合法 JSON）：
```json
{
  "need_plan": true/false,
  "reason": "简要说明为什么需要/不需要规划",
  "steps": [
    {
      "step": 1,
      "action": "工具名称",
      "description": "这一步要做什么",
      "args": {"参数名": "参数值"}
    }
  ]
}
```

规则：
1. 如果用户请求只需1-2步简单操作（如单次查询、单次创建且信息充足），设置 need_plan=false
2. 如果用户请求涉及3步以上操作，或需要多个对象间的关联操作，设置 need_plan=true
3. steps 中的 action 必须是可用工具名称
4. 参数值如果不确定（如需要查询才能获得的ID），用 "TO_BE_QUERIED" 标记"""

        system_prompt = await self.build_system_prompt(user)
        plan_messages = self._build_messages(messages, system_prompt)
        # 在消息末尾追加规划指令
        plan_messages.append({
            "role": "user",
            "content": "请先分析上述请求，生成执行计划（JSON格式）。只输出JSON，不要其他内容。"
        })

        # 调用 LLM 生成计划（不带工具）
        plan_content = ""
        async for event in self._llm_service.chat_stream(plan_messages):
            if event["type"] == "content":
                plan_content += event["content"]
            elif event["type"] == "stop":
                break

        # 解析计划 JSON
        plan = self._parse_plan_json(plan_content)
        return plan

    def _parse_plan_json(self, content: str) -> dict:
        """解析 LLM 返回的计划 JSON"""
        # 尝试提取 JSON 块
        json_match = re.search(r'```json\s*(.*?)\s*```', content, re.DOTALL)
        if json_match:
            content = json_match.group(1)
        else:
            # 尝试直接解析
            json_match = re.search(r'\{.*\}', content, re.DOTALL)
            if json_match:
                content = json_match.group(0)

        try:
            return json.loads(content)
        except json.JSONDecodeError:
            logger.warning(f"计划 JSON 解析失败: {content[:200]}")
            return {"need_plan": False, "reason": "计划解析失败", "steps": []}

    def _build_messages(self, messages: list, system_prompt: str) -> list:
        """构建完整的请求消息列表"""
        result = [{"role": "system", "content": system_prompt}]
        for msg in messages:
            role = msg.get("role", "user")
            content = msg.get("content", "")
            if role in ("user", "assistant"):
                result.append({"role": role, "content": content})
            elif role == "tool":
                result.append(
                    {
                        "role": "tool",
                        "tool_call_id": msg.get("tool_call_id", ""),
                        "content": content,
                    }
                )
        return result
