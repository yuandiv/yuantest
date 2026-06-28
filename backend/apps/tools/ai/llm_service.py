# -*- coding: utf-8 -*-
"""
LLM 服务层
统一封装 OpenAI 兼容 API 调用，支持流式、工具调用、思考链提取
使用 httpx 异步客户端，避免阻塞 ASGI 事件循环
"""

import json
import logging
import httpx
from .utils import extract_thinking_content, strip_think_tags

logger = logging.getLogger(__name__)


class LLMService:
    """LLM 服务，兼容所有 OpenAI API 格式"""

    _client: httpx.AsyncClient = None

    def __init__(self, config=None):
        self.config = config or {}

    @classmethod
    def get_client(cls) -> httpx.AsyncClient:
        """获取或创建共享的 httpx 异步客户端（连接池复用）"""
        if cls._client is None or cls._client.is_closed:
            cls._client = httpx.AsyncClient(timeout=httpx.Timeout(120.0))
        return cls._client

    @classmethod
    async def close_client(cls):
        """关闭 httpx 客户端，释放连接池资源"""
        if cls._client is not None and not cls._client.is_closed:
            await cls._client.aclose()
            cls._client = None

    def _get_api_url(self):
        url = self.config.get("api_url", "https://api.openai.com/v1").rstrip("/")
        # 自动补全 /v1 后缀（如果用户未包含）
        if not url.endswith("/v1") and not url.endswith("/v1/"):
            url = url + "/v1"
        return url

    def _get_api_key(self):
        return self.config.get("api_key", "")

    def _get_model(self):
        from django.conf import settings
        return self.config.get("model", settings.DEFAULT_LLM_MODEL)

    def _get_temperature(self):
        return self.config.get("temperature", 0.7)

    def _get_max_tokens(self):
        return self.config.get("max_tokens", 2048)

    def _build_headers(self):
        headers = {"Content-Type": "application/json"}
        api_key = self._get_api_key()
        if api_key:
            headers["Authorization"] = f"Bearer {api_key}"
        return headers

    def _build_payload(self, messages, tools=None, stream=False, temperature=None, max_tokens=None):
        payload = {
            "model": self._get_model(),
            "messages": messages,
            "temperature": temperature if temperature is not None else self._get_temperature(),
            "max_tokens": max_tokens if max_tokens is not None else self._get_max_tokens(),
            "stream": stream,
        }
        if tools:
            payload["tools"] = tools
            payload["tool_choice"] = "auto"
        return payload

    async def chat(self, messages, temperature=None, max_tokens=None):
        """单次 LLM 调用（非流式）"""
        url = f"{self._get_api_url()}/chat/completions"
        payload = self._build_payload(messages, stream=False, temperature=temperature, max_tokens=max_tokens)

        try:
            client = self.get_client()
            response = await client.post(url, headers=self._build_headers(), json=payload)
            response.raise_for_status()
            data = response.json()
            choices = data.get("choices", [])
            if choices:
                message = choices[0].get("message", {})
                content = message.get("content", "")
                thinking = extract_thinking_content(message)
                content = strip_think_tags(content)
                finish_reason = choices[0].get("finish_reason")
                usage = data.get("usage", {})
                if finish_reason == "length":
                    logger.warning(
                        f"LLM 响应被截断 (finish_reason=length)，考虑增加 max_tokens。当前: {max_tokens or self._get_max_tokens()}"
                    )
                return {
                    "content": content,
                    "thinking": thinking,
                    "tool_calls": message.get("tool_calls"),
                    "finish_reason": finish_reason,
                    "usage": usage,
                }
            return {"content": "", "thinking": "", "tool_calls": None, "finish_reason": None, "usage": {}}
        except Exception as e:
            logger.error(f"LLM chat error: {e}")
            raise

    async def chat_stream(self, messages, temperature=None, max_tokens=None):
        """
        流式 LLM 调用（无工具）
        返回异步生成器，每次 yield 一个事件字典
        """
        url = f"{self._get_api_url()}/chat/completions"
        payload = self._build_payload(messages, stream=True, temperature=temperature, max_tokens=max_tokens)

        try:
            client = self.get_client()
            async with client.stream("POST", url, headers=self._build_headers(), json=payload) as response:
                if response.status_code >= 400:
                    error_content = await self._read_stream_error(response)
                    yield {"type": "error", "content": self._format_status_error(response.status_code, error_content)}
                    return
                async for event in self._parse_stream_response(response):
                    yield event
                # 确保流式响应被完全消费，避免连接池复用时出现
                # "Attempted to access streaming response content" 错误
                await self._drain_response(response)
        except httpx.ConnectError:
            yield {"type": "error", "content": "无法连接到 AI 服务，请检查 API 地址是否正确"}
            return
        except httpx.TimeoutException:
            yield {"type": "error", "content": "请求超时，请稍后再试"}
            return
        except Exception as e:
            yield {"type": "error", "content": f"请求失败: {str(e)}"}
            return

    async def chat_with_tools_stream(self, messages, tools, temperature=None, max_tokens=None):
        """
        带工具的流式 LLM 调用
        返回异步生成器，yield 事件字典，包含 content/thinking/tool_calls/stop 等
        """
        url = f"{self._get_api_url()}/chat/completions"
        payload = self._build_payload(messages, tools=tools, stream=True, temperature=temperature, max_tokens=max_tokens)

        try:
            client = self.get_client()
            async with client.stream("POST", url, headers=self._build_headers(), json=payload) as response:
                if response.status_code >= 400:
                    error_content = await self._read_stream_error(response)
                    yield {"type": "error", "content": self._format_status_error(response.status_code, error_content)}
                    return
                async for event in self._parse_stream_response(response):
                    yield event
                # 确保流式响应被完全消费
                await self._drain_response(response)
        except httpx.ConnectError:
            yield {"type": "error", "content": "无法连接到 AI 服务，请检查 API 地址是否正确"}
            return
        except httpx.TimeoutException:
            yield {"type": "error", "content": "请求超时，请稍后再试"}
            return
        except Exception as e:
            yield {"type": "error", "content": f"请求失败: {str(e)}"}
            return

    async def _parse_stream_response(self, response):
        """
        解析流式响应
        yield 事件类型：
        - {"type": "content", "content": "..."} — 文本内容增量
        - {"type": "thinking", "content": "..."} — 思考链增量
        - {"type": "thinking_end"} — 思考结束（推理→内容切换时自动发出）
        - {"type": "tool_calls", "tool_calls": [...]} — 工具调用完成
        - {"type": "stop", "finish_reason": "..."} — 停止
        - {"type": "usage", "usage": {...}} — Token 用量
        """
        tool_calls_buffer = {}
        current_tool_call_id = None
        # 跟踪推理状态：模型从 reasoning 切换到 content 时自动发出 thinking_end
        has_thinking = False

        async for line in response.aiter_lines():
            if not line:
                continue

            line = line.strip()
            if not line.startswith("data: "):
                continue

            data_str = line[6:]
            if data_str == "[DONE]":
                break

            try:
                data = json.loads(data_str)
            except json.JSONDecodeError:
                continue

            choices = data.get("choices", [])
            if not choices:
                # 可能有 usage 信息
                usage = data.get("usage")
                if usage:
                    yield {"type": "usage", "usage": usage}
                continue

            choice = choices[0]
            delta = choice.get("delta", {})
            finish_reason = choice.get("finish_reason")

            # 处理思考链内容（部分 API 在 choice 层级，部分在 delta 层级）
            thinking_content = extract_thinking_content(choice)
            if not thinking_content:
                thinking_content = extract_thinking_content(delta)
            if thinking_content:
                has_thinking = True
                yield {"type": "thinking", "content": thinking_content}
                logger.debug(f"推理内容增量: {thinking_content[:80]}...")

            # 处理工具调用
            if delta.get("tool_calls"):
                # 推理→工具调用切换时发出 thinking_end
                if has_thinking:
                    yield {"type": "thinking_end"}
                    has_thinking = False
                for tool_call_delta in delta["tool_calls"]:
                    tc_id = tool_call_delta.get("id") or current_tool_call_id
                    if tc_id:
                        current_tool_call_id = tc_id
                    tc_index = tool_call_delta.get("index", 0)

                    if tc_index not in tool_calls_buffer:
                        tool_calls_buffer[tc_index] = {
                            "id": tc_id or "",
                            "type": "function",
                            "function": {"name": "", "arguments": ""},
                        }

                    if tool_call_delta.get("id"):
                        tool_calls_buffer[tc_index]["id"] = tool_call_delta["id"]
                    if tool_call_delta.get("function", {}).get("name"):
                        tool_calls_buffer[tc_index]["function"]["name"] += tool_call_delta["function"]["name"]
                    if tool_call_delta.get("function", {}).get("arguments"):
                        tool_calls_buffer[tc_index]["function"]["arguments"] += tool_call_delta["function"]["arguments"]

            # 处理文本内容（清除 think 标签）
            if delta.get("content"):
                # 推理→内容切换时发出 thinking_end
                if has_thinking:
                    yield {"type": "thinking_end"}
                    has_thinking = False
                content = delta["content"]
                # 清除  {{--<think> 标签（防止思考内容同时出现在 content 中）
                content = strip_think_tags(content)
                if content:
                    yield {"type": "content", "content": content}

            # 工具调用完成
            if finish_reason == "tool_calls" and tool_calls_buffer:
                completed_calls = []
                for tc_index in sorted(tool_calls_buffer.keys()):
                    tool_call = tool_calls_buffer[tc_index]
                    func_args_str = tool_call["function"]["arguments"]
                    try:
                        func_args = json.loads(func_args_str)
                    except json.JSONDecodeError:
                        func_args = {}
                    completed_calls.append({
                        "id": tool_call["id"],
                        "type": "function",
                        "function": {
                            "name": tool_call["function"]["name"],
                            "arguments": func_args,
                        },
                    })
                yield {"type": "tool_calls", "tool_calls": completed_calls}
                tool_calls_buffer = {}
                current_tool_call_id = None

            # 停止
            if finish_reason == "stop":
                # 如果还有未结束的思考，发出 thinking_end
                if has_thinking:
                    yield {"type": "thinking_end"}
                    has_thinking = False
                usage = data.get("usage", {})
                yield {"type": "stop", "finish_reason": "stop", "usage": usage}

    async def _drain_response(self, response):
        """完全消费流式响应的剩余内容，确保连接可以安全复用"""
        try:
            async for _ in response.aiter_bytes():
                pass
        except Exception:
            pass

    async def _read_stream_error(self, response):
        """安全读取流式响应的错误内容"""
        try:
            content = await response.aread()
            return content.decode("utf-8", errors="replace")
        except Exception:
            return ""

    def _format_status_error(self, status_code, error_content=""):
        """格式化 HTTP 状态码错误信息（流式安全）"""
        error_detail = ""
        if error_content:
            try:
                error_body = json.loads(error_content)
                error_detail = error_body.get("error", {}).get("message", "") or str(error_body)
            except (ValueError, AttributeError):
                error_detail = error_content[:200]

        if status_code == 401:
            return "API Key 无效或已过期，请检查设置"
        elif status_code == 429:
            return "请求过于频繁，请稍后再试"
        elif status_code == 404:
            return f"模型 {self._get_model()} 不可用，请检查模型名称"
        else:
            msg = f"AI 服务返回错误: {status_code}"
            if error_detail:
                msg += f"，详情: {error_detail}"
            return msg

    def _format_http_error(self, e):
        """格式化 HTTP 错误信息（非流式调用使用）"""
        status_code = e.response.status_code if e.response is not None else 0
        error_detail = ""
        if e.response is not None:
            try:
                error_body = e.response.json()
                error_detail = error_body.get("error", {}).get("message", "") or str(error_body)
            except (ValueError, AttributeError):
                try:
                    error_detail = e.response.text[:200]
                except Exception:
                    pass

        if status_code == 401:
            return "API Key 无效或已过期，请检查设置"
        elif status_code == 429:
            return "请求过于频繁，请稍后再试"
        elif status_code == 404:
            return f"模型 {self._get_model()} 不可用，请检查模型名称"
        elif status_code == 0:
            msg = "AI 服务请求失败，未获取到响应状态码"
            if error_detail:
                msg += f"，详情: {error_detail}"
            return msg
        else:
            msg = f"AI 服务返回错误: {status_code}"
            if error_detail:
                msg += f"，详情: {error_detail}"
            return msg
