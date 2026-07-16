# -*- coding: utf-8 -*-

import json
import asyncio
import uuid
import re
import httpx
from django.core.exceptions import RequestAborted
from django.http import StreamingHttpResponse
from rest_framework.permissions import IsAuthenticated
from rest_framework.views import APIView
from core.async_view import AsyncAPIView
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from .models import AiConversation, AiMessage, AiMCPConfig, AiAgentConfig, AiSkillConfig, AiModelConfig
from .serializers import (
    AiConversationSerializer, AiConversationListSerializer,
    AiMessageSerializer, AiMCPConfigSerializer, AiAgentConfigSerializer,
    AiSkillConfigSerializer,
    AiModelConfigSerializer,
)
from .services import call_agent_stream, call_openai_stream
from .agent_service import get_agent_service
from .skill_manager import SkillManager
from .mcp_manager import MCP_PRESETS
from .utils import sse_format


def _extract_script_from_sse(script_content):
    """从 SSE 流式内容中提取脚本代码"""
    full_text = ""
    for chunk in script_content:
        try:
            if chunk.startswith("data: "):
                data = json.loads(chunk[6:])
                if data.get("type") == "content":
                    full_text += data.get("content", "")
        except (json.JSONDecodeError, TypeError):
            continue

    # 提取代码块中的内容
    code_block_pattern = re.compile(r'```(?:python|typescript|ts|js)?\s*\n(.*?)```', re.DOTALL)
    match = code_block_pattern.search(full_text)
    if match:
        return match.group(1).strip()
    return full_text.strip() if full_text.strip() else None


async def _auto_save_script(testcase_data, script, framework_type):
    """自动回填脚本到用例"""
    testcase_id = testcase_data.get("id")
    if not testcase_id:
        return
    try:
        from apps.tms.testcase.models import TestCase
        testcase = await TestCase.objects.filter(id=testcase_id).afirst()
        if testcase:
            testcase.script = script
            testcase.script_source = "ai"
            testcase.script_config = {
                "framework_type": framework_type,
                "auto_saved": True,
            }
            await testcase.asave()
    except Exception:
        pass


async def _validate_and_save_report(testcase_data, script, framework_type):
    """验证脚本质量并保存质量报告

    调用框架适配器的validate_script方法，将检查结果写入ScriptQualityReport。

    Args:
        testcase_data: 用例数据字典
        script: 脚本内容
        framework_type: 框架类型

    Returns:
        dict: 质量检查结果（保存失败返回None）
    """
    try:
        from apps.tms.testcase.adapters.registry import get_adapter
        from apps.tms.testcase.models import ScriptQualityReport

        adapter = get_adapter(framework_type)
        testcase_steps = testcase_data.get("steps", [])
        result = adapter.validate_script(script, testcase_steps)

        # 保存质量报告到数据库
        testcase_id = testcase_data.get("id")
        if testcase_id:
            await ScriptQualityReport.objects.acreate(
                testcase_id=testcase_id,
                script_source="ai",
                overall_score=result["overall_score"],
                quality_level=result["quality_level"],
                syntax_passed=result["syntax_passed"],
                static_score=result["static_score"],
                semantic_coverage=result["semantic_coverage"],
                details={
                    "syntax_errors": result["syntax_errors"],
                    "static_issues": result["static_issues"],
                },
                suggestions=result["suggestions"],
            )

        return result
    except Exception:
        return None


class AiChatView(AsyncAPIView):
    """AI助手对话接口"""

    permission_classes = [IsAuthenticated]

    async def post(self, request, *args, **kwargs):
        messages = request.data.get("messages", [])
        config = request.data.get("config", {})
        conversation_id = request.data.get("conversation_id")
        agent_id = request.data.get("agent_id")
        selected_skills = request.data.get("selected_skills", [])
        user = request.user

        # 如果前端未传 api_key，尝试从数据库模型配置中查找
        if not config.get("api_key"):
            model_name = config.get("model", "")
            if model_name:
                try:
                    model_cfg = await AiModelConfig.objects.filter(
                        model_name=model_name, is_active=True
                    ).afirst()
                    if model_cfg and model_cfg.api_key:
                        config["api_key"] = model_cfg.api_key
                        config["api_url"] = model_cfg.api_url
                except Exception:
                    pass

        # 通过 agent_id 查找智能体配置
        agent_config = None
        if agent_id:
            try:
                agent_config = await AiAgentConfig.objects.filter(agent_id=agent_id).afirst()
            except Exception:
                pass

        if not agent_config:
            # fallback 到 chat 智能体
            agent_config = await AiAgentConfig.objects.filter(
                is_builtin=True
            ).afirst()

        # 从 agent_config 提取配置
        # agent_config 已存在，直接使用
        max_rounds = agent_config.max_rounds if agent_config else None
        if agent_config:
            config["max_iterations"] = agent_config.max_iterations

        # 注入 Skill 路由提示词到 config
        try:
            skill_prompt = ""
            if selected_skills:
                skill_prompt = SkillManager.build_selected_skills_prompt(selected_skills)
            if not skill_prompt and agent_config:
                skill_prompt = SkillManager.build_auto_routing_prompt(agent_config)
            if skill_prompt:
                config["skill_prompt"] = skill_prompt
        except Exception:
            pass

        # 保存用户消息
        conversation = None
        if conversation_id:
            try:
                conversation = await AiConversation.objects.filter(
                    id=conversation_id, user=user
                ).afirst()
            except AiConversation.DoesNotExist:
                conversation = None

        # 如果没有对话，自动创建
        if not conversation:
            first_user_msg = ""
            for msg in messages:
                if msg.get("role") == "user" and msg.get("content"):
                    first_user_msg = msg["content"][:20]
                    break
            conversation = await AiConversation.objects.acreate(
                title=first_user_msg or "新对话",
                user=user,
                creator=user,
            )

        # 检查对话轮次是否已达上限
        if max_rounds and conversation:
            user_msg_count = await AiMessage.objects.filter(
                conversation=conversation, role="user"
            ).acount()
            if user_msg_count >= max_rounds:
                async def error_stream():
                    yield sse_format({
                        "type": "error",
                        "content": f"对话已达到最大轮次限制（{max_rounds}轮），请新建对话继续",
                    })
                    yield sse_format({"type": "done"})

                response = StreamingHttpResponse(
                    error_stream(),
                    content_type="text/event-stream",
                )
                response["Cache-Control"] = "no-cache"
                response["X-Accel-Buffering"] = "no"
                response["X-Conversation-Id"] = str(conversation.id)
                return response

        # 保存当前用户消息（最后一条）
        last_user_msg_id = None
        if messages:
            last_msg = messages[-1]
            if last_msg.get("role") == "user":
                user_msg_obj = await AiMessage.objects.acreate(
                    conversation=conversation,
                    role="user",
                    content=last_msg.get("content", ""),
                    agent_config=agent_config,
                    creator=user,
                )
                last_user_msg_id = user_msg_obj.id

        conversation_id_val = conversation.id

        async def event_stream():
            ai_content = ""
            current_thinking = ""
            current_iteration = None
            current_tool_call = None
            cancel_event = asyncio.Event()
            # 可观测性：累积本轮 token 用量，用于更新对话级聚合
            round_usage = {"prompt_tokens": 0, "completion_tokens": 0, "total_tokens": 0}
            round_request_id = None

            try:
                async for chunk in call_agent_stream(
                    agent_id, messages, config, user, cancel_event,
                    conversation_id=conversation_id_val,
                ):
                    # chunk 格式: "data: {...}\n\n"
                    try:
                        if chunk.startswith("data: "):
                            data_str = chunk[6:].strip()
                            if data_str:
                                data = json.loads(data_str)
                                if data.get("type") == "content":
                                    ai_content += data.get("content", "")
                                elif data.get("type") == "thinking":
                                    current_iteration = data.get("iteration", 1)
                                    current_thinking += data.get("content", "")
                                elif data.get("type") == "thinking_end":
                                    # 保存本轮思考为独立消息
                                    if current_thinking:
                                        await AiMessage.objects.acreate(
                                            conversation=conversation,
                                            role="thinking",
                                            content="",
                                            thinking=current_thinking,
                                            iteration=current_iteration,
                                            agent_config=agent_config,
                                            creator=user,
                                        )
                                        current_thinking = ""
                                        current_iteration = None
                                elif data.get("type") == "content_end":
                                    # 本轮文本内容结束，保存为独立的 assistant 消息
                                    if ai_content:
                                        await AiMessage.objects.acreate(
                                            conversation=conversation,
                                            role="assistant",
                                            content=ai_content,
                                            iteration=data.get("iteration"),
                                            agent_config=agent_config,
                                            creator=user,
                                        )
                                        ai_content = ""
                                elif data.get("type") == "tool_call":
                                    # 保存工具调用消息
                                    current_tool_call = data
                                    await AiMessage.objects.acreate(
                                        conversation=conversation,
                                        role="tool",
                                        content="",
                                        tool_name=data.get("tool_name", ""),
                                        tool_call_id=data.get("tool_call_id", ""),
                                        tool_args=data.get("tool_args"),
                                        agent_config=agent_config,
                                        creator=user,
                                    )
                                elif data.get("type") == "plan":
                                    # 保存执行计划消息
                                    await AiMessage.objects.acreate(
                                        conversation=conversation,
                                        role="plan",
                                        content=json.dumps({
                                            "steps": data.get("steps", []),
                                            "reason": data.get("reason", ""),
                                        }, ensure_ascii=False),
                                        agent_config=agent_config,
                                        creator=user,
                                    )
                                elif data.get("type") == "tool_result":
                                    # 更新工具调用结果
                                    if current_tool_call and current_tool_call.get("tool_call_id") == data.get("tool_call_id"):
                                        await AiMessage.objects.filter(
                                            conversation=conversation,
                                            tool_call_id=data.get("tool_call_id"),
                                        ).aupdate(tool_result=data.get("result"))
                                        current_tool_call = None
                                elif data.get("type") == "usage":
                                    # P2 可观测性：累积本轮 token 用量
                                    usage_data = data.get("usage", {})
                                    round_usage["prompt_tokens"] += usage_data.get("prompt_tokens", 0)
                                    round_usage["completion_tokens"] += usage_data.get("completion_tokens", 0)
                                    round_usage["total_tokens"] += usage_data.get("total_tokens", 0)
                                elif data.get("type") == "trace_summary":
                                    # P2 可观测性：记录本轮 request_id，用于关联 trace
                                    round_request_id = data.get("request_id")
                                elif data.get("type") == "done":
                                    # AI 回复完成，保存 AI 消息
                                    if ai_content:
                                        await AiMessage.objects.acreate(
                                            conversation=conversation,
                                            role="assistant",
                                            content=ai_content,
                                            iteration=data.get("iteration"),
                                            is_final=True,
                                            agent_config=agent_config,
                                            creator=user,
                                        )
                                        ai_content = ""
                                    else:
                                        # 如果 done 时没有未保存的内容，将最后一条 assistant 消息标记为 is_final
                                        last_assistant = await AiMessage.objects.filter(
                                            conversation=conversation, role="assistant"
                                        ).order_by("-create_time").afirst()
                                        if last_assistant and not last_assistant.is_final:
                                            await AiMessage.objects.filter(id=last_assistant.id).aupdate(is_final=True)
                                    # 更新用户消息状态为已完成
                                    if last_user_msg_id:
                                        await AiMessage.objects.filter(id=last_user_msg_id).aupdate(status="completed")
                                    # P2 可观测性：更新对话级 token 聚合
                                    if round_usage["total_tokens"] > 0:
                                        from django.db.models import F
                                        await AiConversation.objects.filter(id=conversation.id).aupdate(
                                            total_prompt_tokens=F("total_prompt_tokens") + round_usage["prompt_tokens"],
                                            total_completion_tokens=F("total_completion_tokens") + round_usage["completion_tokens"],
                                            total_tokens=F("total_tokens") + round_usage["total_tokens"],
                                        )
                                    # P3 长期记忆：后台异步提取记忆（不阻塞 SSE 响应）
                                    try:
                                        from .memory_service import memory_service
                                        asyncio.create_task(
                                            memory_service.extract_from_conversation(
                                                conversation_id=str(conversation.id),
                                                user=user,
                                                agent_config=agent_config,
                                            )
                                        )
                                    except Exception:
                                        pass
                                elif data.get("type") == "error":
                                    if ai_content:
                                        await AiMessage.objects.acreate(
                                            conversation=conversation,
                                            role="assistant",
                                            content=ai_content,
                                            agent_config=agent_config,
                                            creator=user,
                                        )
                                    # 更新用户消息状态为出错
                                    if last_user_msg_id:
                                        await AiMessage.objects.filter(id=last_user_msg_id).aupdate(status="error")
                    except (json.JSONDecodeError, KeyError):
                        pass
                    yield chunk
            except (RequestAborted, GeneratorExit, asyncio.CancelledError):
                # 客户端断开连接或生成器被关闭，设置取消事件并停止流式输出
                cancel_event.set()
                # 更新用户消息状态为已终止
                if last_user_msg_id:
                    await AiMessage.objects.filter(id=last_user_msg_id).aupdate(status="stopped")
                return

        response = StreamingHttpResponse(
            event_stream(),
            content_type="text/event-stream",
        )
        response["Cache-Control"] = "no-cache"
        response["X-Accel-Buffering"] = "no"
        response["X-Conversation-Id"] = str(conversation_id_val)
        return response


class AiConversationViewSet(CustomModelViewSet):
    """AI对话管理接口"""
    queryset = AiConversation.objects.all()
    serializer_class = AiConversationSerializer
    list_serializer_class = AiConversationListSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        """只返回当前用户的对话"""
        return AiConversation.objects.filter(user=self.request.user)

    def perform_create(self, serializer):
        """创建对话时自动关联当前用户"""
        serializer.save(user=self.request.user, creator=self.request.user)


class AiTestConnectionView(APIView):
    """AI连接测试接口"""
    permission_classes = [IsAuthenticated]

    def post(self, request, *args, **kwargs):
        api_url = request.data.get("api_url", "").rstrip("/")
        api_key = request.data.get("api_key", "")
        model_config_id = request.data.get("model_config_id")

        if not api_url:
            return JsonResponse(code=400, msg="API 地址不能为空")

        # 如果没有传 api_key 但传了 model_config_id，从数据库查找
        if not api_key and model_config_id:
            try:
                from .models import AiModelConfig
                cfg = AiModelConfig.objects.get(id=model_config_id)
                api_key = cfg.api_key
            except (AiModelConfig.DoesNotExist, ValueError):
                pass

        # 自动补全 /v1 后缀，与 LLMService 保持一致
        if not api_url.endswith("/v1"):
            api_url = api_url + "/v1"

        models_url = f"{api_url}/models"
        headers = {"Content-Type": "application/json"}
        if api_key:
            headers["Authorization"] = f"Bearer {api_key}"

        try:
            with httpx.Client(timeout=10) as client:
                response = client.get(models_url, headers=headers)
            if response.status_code == 200:
                return JsonResponse(data={"success": True}, msg="连接成功")
            elif response.status_code == 401:
                return JsonResponse(data={"success": False, "error": "API Key 无效或已过期"})
            else:
                return JsonResponse(data={"success": False, "error": f"服务返回错误: {response.status_code}"})
        except httpx.ConnectError:
            return JsonResponse(data={"success": False, "error": "无法连接到 AI 服务，请检查 API 地址"})
        except httpx.TimeoutException:
            return JsonResponse(data={"success": False, "error": "连接超时，请稍后再试"})
        except Exception as e:
            return JsonResponse(data={"success": False, "error": str(e)})


class GenerateScriptView(AsyncAPIView):
    """AI脚本生成接口 - 使用 ScriptGeneratorAgent，支持多框架"""
    permission_classes = [IsAuthenticated]

    async def post(self, request, *args, **kwargs):
        testcase_data = request.data.get("testcase", {})
        config = request.data.get("config", {})
        framework_type = request.data.get("framework_type", "pytest")
        auto_save = request.data.get("auto_save", True)
        auto_validate = request.data.get("auto_validate", True)

        if not config.get("api_key"):
            return JsonResponse(code=500, msg="未配置 API Key")

        # 构建消息（传入框架类型）
        from .prompt_builder import build_script_prompt
        prompt = build_script_prompt(testcase_data, framework_type)
        messages = [{"role": "user", "content": prompt}]

        # 注入 framework_type 到 config，供 ScriptGeneratorAgent 读取
        config["framework_type"] = framework_type

        async def event_stream():
            script_content = []
            try:
                async for chunk in call_agent_stream("script_generator", messages, config, request.user):
                    script_content.append(chunk)
                    yield chunk
            except (RequestAborted, GeneratorExit):
                return

            # 自动回填脚本到用例
            if auto_save and script_content:
                script = _extract_script_from_sse(script_content)
                if script:
                    await _auto_save_script(testcase_data, script, framework_type)

                    # 自动质量检查
                    if auto_validate:
                        validation_result = await _validate_and_save_report(
                            testcase_data, script, framework_type
                        )
                        if validation_result:
                            # 推送质量检查结果到前端
                            yield sse_format({
                                "type": "script_validation",
                                "data": validation_result,
                            })

        response = StreamingHttpResponse(
            event_stream(),
            content_type="text/event-stream",
        )
        response["Cache-Control"] = "no-cache"
        response["X-Accel-Buffering"] = "no"
        return response


class AiAgentListView(APIView):
    """可用智能体列表接口"""
    permission_classes = [IsAuthenticated]

    def get(self, request, *args, **kwargs):
        agent_service = get_agent_service()
        agents = agent_service.list_agents()
        return JsonResponse(data=agents, msg="获取成功")


class AiTestPlanView(AsyncAPIView):
    """测试规划接口"""
    permission_classes = [IsAuthenticated]

    async def post(self, request, *args, **kwargs):
        description = request.data.get("description", "")
        config = request.data.get("config", {})

        if not config.get("api_key"):
            return JsonResponse(code=500, msg="未配置 API Key")

        if not description:
            return JsonResponse(code=400, msg="需求描述不能为空")

        messages = [{"role": "user", "content": description}]

        async def event_stream():
            try:
                async for chunk in call_agent_stream("test_planner", messages, config, request.user):
                    yield chunk
            except (RequestAborted, GeneratorExit):
                return

        response = StreamingHttpResponse(
            event_stream(),
            content_type="text/event-stream",
        )
        response["Cache-Control"] = "no-cache"
        response["X-Accel-Buffering"] = "no"
        return response


class AiBugAnalysisView(AsyncAPIView):
    """缺陷分析接口"""
    permission_classes = [IsAuthenticated]

    async def post(self, request, *args, **kwargs):
        query = request.data.get("query", "分析缺陷的分布情况")
        config = request.data.get("config", {})

        if not config.get("api_key"):
            return JsonResponse(code=500, msg="未配置 API Key")

        messages = [{"role": "user", "content": query}]

        async def event_stream():
            try:
                async for chunk in call_agent_stream("bug_analyzer", messages, config, request.user):
                    yield chunk
            except (RequestAborted, GeneratorExit):
                return

        response = StreamingHttpResponse(
            event_stream(),
            content_type="text/event-stream",
        )
        response["Cache-Control"] = "no-cache"
        response["X-Accel-Buffering"] = "no"
        return response


class AiAgentConfigViewSet(CustomModelViewSet):
    """智能体配置管理接口"""
    queryset = AiAgentConfig.objects.all()
    serializer_class = AiAgentConfigSerializer
    permission_classes = [IsAuthenticated]

    def perform_create(self, serializer):
        serializer.save(creator=self.request.user)

    def perform_update(self, serializer):
        serializer.save(modifier=self.request.user)



# ===== MCP 状态 / 预设 / 导入 =====

class AiMCPStatusView(APIView):
    """MCP 连接状态查询接口"""
    permission_classes = [IsAuthenticated]

    def get(self, request, *args, **kwargs):
        agent_service = get_agent_service()
        mcp_status = agent_service.mcp_manager.get_status()

        # 补充数据库中的 id 和配置信息
        try:
            configs = {c.name: c for c in AiMCPConfig.objects.all()}
            for server in mcp_status["servers"]:
                config = configs.get(server["name"])
                if config:
                    server["id"] = config.id
                    server["description"] = config.description
                    server["source"] = config.source
                    server["transport_type"] = config.transport_type
        except Exception:
            pass

        return JsonResponse(data=mcp_status, msg="获取成功")


class AiMCPPresetView(APIView):
    """MCP 预设管理接口"""
    permission_classes = [IsAuthenticated]

    def get(self, request, *args, **kwargs):
        """获取内置预设列表（含是否已添加标记）"""
        existing_names = set(AiMCPConfig.objects.values_list("name", flat=True))
        presets = []
        for p in MCP_PRESETS:
            preset = {**p, "added": p["name"] in existing_names}
            presets.append(preset)
        return JsonResponse(data=presets, msg="获取成功")

    def post(self, request, *args, **kwargs):
        """添加指定预设"""
        name = request.data.get("name")
        if not name:
            return JsonResponse(code=400, msg="预设名称不能为空")

        preset = next((p for p in MCP_PRESETS if p["name"] == name), None)
        if not preset:
            return JsonResponse(code=404, msg=f"未找到预设: {name}")

        if AiMCPConfig.objects.filter(name=name).exists():
            return JsonResponse(code=400, msg=f"预设 {name} 已添加")

        config = AiMCPConfig.objects.create(
            name=preset["name"],
            transport_type=preset.get("transport_type", "stdio"),
            command=preset.get("command", ""),
            args=preset.get("args", []),
            env=preset.get("env", {}),
            description=preset.get("description", ""),
            source="builtin",
            enabled=True,
            creator=request.user,
        )
        return JsonResponse(data=AiMCPConfigSerializer(config).data, msg="添加成功")


class AiMCPConfigViewSet(CustomModelViewSet):
    """MCP服务器配置管理接口"""
    queryset = AiMCPConfig.objects.all()
    serializer_class = AiMCPConfigSerializer
    permission_classes = [IsAuthenticated]

    def perform_create(self, serializer):
        serializer.save(creator=self.request.user)

    def perform_update(self, serializer):
        serializer.save(modifier=self.request.user)

    def import_json(self, request, *args, **kwargs):
        """JSON 批量导入 MCP 配置"""
        mcp_servers = request.data.get("mcpServers", {})
        if not mcp_servers:
            return JsonResponse(code=400, msg="配置 JSON 必须包含 'mcpServers' 对象")

        created = 0
        skipped = 0
        errors = []

        for name, config_data in mcp_servers.items():
            if AiMCPConfig.objects.filter(name=name).exists():
                skipped += 1
                continue

            try:
                # 判断传输类型：有 command 字段则为 stdio
                transport_type = "stdio" if config_data.get("command") else "http"
                AiMCPConfig.objects.create(
                    name=name,
                    transport_type=transport_type,
                    command=config_data.get("command", ""),
                    args=config_data.get("args", []),
                    env=config_data.get("env", {}),
                    server_url=config_data.get("url", ""),
                    description=config_data.get("description", ""),
                    source="manual",
                    enabled=True,
                    creator=request.user,
                )
                created += 1
            except Exception as e:
                errors.append({"name": name, "error": str(e)})

        return JsonResponse(data={
            "created": created,
            "skipped": skipped,
            "errors": errors,
        }, msg=f"导入完成: 新增 {created} 个, 跳过 {skipped} 个")


# ===== Skill 配置管理 =====

class AiSkillConfigViewSet(CustomModelViewSet):
    """AI技能配置管理接口"""
    queryset = AiSkillConfig.objects.all()
    serializer_class = AiSkillConfigSerializer
    permission_classes = [IsAuthenticated]

    def perform_create(self, serializer):
        serializer.save(creator=self.request.user)

    def perform_update(self, serializer):
        serializer.save(modifier=self.request.user)

    def perform_destroy(self, instance):
        if instance.is_builtin:
            from rest_framework.exceptions import PermissionDenied
            raise PermissionDenied("内置技能不可删除")
        instance.delete()

    def list(self, request, *args, **kwargs):
        """列出所有 Skill，支持按 enabled 过滤"""
        queryset = self.filter_queryset(self.get_queryset())
        enabled = request.query_params.get("enabled")
        if enabled is not None:
            queryset = queryset.filter(enabled=enabled == "true")

        serializer = self.get_serializer(queryset, many=True)
        return JsonResponse(data=serializer.data, msg="获取成功")


# ===== 质量标准管理 =====


def _deep_merge(base: dict, override: dict) -> dict:
    """深度合并字典，override 中的值覆盖 base"""
    result = base.copy()
    for key, value in override.items():
        if key in result and isinstance(result[key], dict) and isinstance(value, dict):
            result[key] = _deep_merge(result[key], value)
        else:
            result[key] = value
    return result


class QualityStandardView(APIView):
    """质量标准配置管理接口"""
    permission_classes = [IsAuthenticated]

    def get(self, request):
        """获取当前生效的质量标准配置"""
        from .quality_standard import get_quality_standard
        return JsonResponse(data=get_quality_standard(), msg="获取成功")

    def put(self, request):
        """更新质量标准配置（管理员）"""
        from .quality_standard import save_quality_standard, get_quality_standard
        if not request.user.is_superuser:
            return JsonResponse(data=[], msg="仅管理员可修改质量标准", code=403)
        current = get_quality_standard()
        merged = _deep_merge(current, request.data)
        save_quality_standard(merged)
        return JsonResponse(data=merged, msg="质量标准更新成功")

    def post(self, request):
        """重置为默认质量标准"""
        from .quality_standard import save_quality_standard, DEFAULT_QUALITY_STANDARD
        if not request.user.is_superuser:
            return JsonResponse(data=[], msg="仅管理员可重置质量标准", code=403)
        save_quality_standard(DEFAULT_QUALITY_STANDARD)
        return JsonResponse(data=DEFAULT_QUALITY_STANDARD, msg="已重置为默认质量标准")


# ===== 测试设计 / 用例生成 =====


def _parse_mind_map_from_ai(ai_content: str):
    """从 AI 输出中解析思维导图 JSON"""
    from .utils import extract_json_from_text

    json_str = extract_json_from_text(ai_content)
    if not json_str:
        return None

    import json as _json
    try:
        data = _json.loads(json_str)
    except Exception:
        return None

    # 验证 simple-mind-map 格式
    if isinstance(data, dict) and "root" in data:
        return data
    # 尝试包装为 simple-mind-map 格式
    if isinstance(data, dict) and "data" in data:
        return {"root": data}
    if isinstance(data, list) and data:
        # 如果是数组，包装为根节点
        return {
            "root": {
                "data": {"text": "测试设计"},
                "children": data if all(isinstance(c, dict) for c in data) else [],
            }
        }
    return None


class GenerateDesignView(AsyncAPIView):
    """AI测试设计生成接口"""
    permission_classes = [IsAuthenticated]

    async def post(self, request, *args, **kwargs):
        requirement_ids = request.data.get("requirement_ids", [])
        product_id = request.data.get("product_id")
        config = request.data.get("config", {})
        design_name = request.data.get("design_name", "")

        if not config.get("api_key"):
            return JsonResponse(code=500, msg="未配置 API Key")
        if not requirement_ids:
            return JsonResponse(code=400, msg="请选择至少一个需求")

        # 构建消息
        from .prompt_builder import build_design_prompt
        prompt = build_design_prompt(requirement_ids, product_id)
        messages = [{"role": "user", "content": prompt}]

        # 保存质量标准快照到 design_config
        from .quality_standard import get_quality_standard
        quality_snapshot = get_quality_standard()
        config["design_config"] = {
            "requirement_ids": requirement_ids,
            "product_id": product_id,
            "quality_standard_snapshot": {
                "name": quality_snapshot.get("name", ""),
                "version": quality_snapshot.get("version", ""),
            },
        }

        async def event_stream():
            ai_content = ""
            try:
                async for chunk in call_agent_stream("design_generator", messages, config, request.user):
                    # 收集 AI 输出内容
                    try:
                        if chunk.startswith("data: "):
                            data_str = chunk[6:].strip()
                            if data_str:
                                data = json.loads(data_str)
                                if data.get("type") == "content":
                                    ai_content += data.get("content", "")
                    except (json.JSONDecodeError, TypeError):
                        pass
                    yield chunk
            except (RequestAborted, GeneratorExit):
                return

            # 流式输出完成后，解析并创建 TestDesign
            mind_map_data = _parse_mind_map_from_ai(ai_content)
            if mind_map_data:
                try:
                    from apps.tms.testdesign.models import TestDesign
                    name = design_name or "AI生成测试设计"
                    design = await TestDesign.objects.acreate(
                        name=name,
                        product_id=product_id,
                        params=mind_map_data,
                        reqs=requirement_ids,
                        design_source="ai_generated",
                        design_config=config.get("design_config", {}),
                        creator=request.user,
                    )
                    # 发送设计创建成功事件
                    yield sse_format({
                        "type": "design_created",
                        "design_id": str(design.id),
                        "design_name": design.name,
                    })
                except Exception as e:
                    yield sse_format({
                        "type": "error",
                        "content": f"测试设计保存失败: {str(e)}",
                    })
            else:
                yield sse_format({
                    "type": "warning",
                    "content": "AI 输出无法解析为有效的思维导图格式，请手动创建测试设计",
                })

        response = StreamingHttpResponse(
            event_stream(),
            content_type="text/event-stream",
        )
        response["Cache-Control"] = "no-cache"
        response["X-Accel-Buffering"] = "no"
        return response


class GenerateCasesView(AsyncAPIView):
    """AI测试用例生成接口"""
    permission_classes = [IsAuthenticated]

    async def post(self, request, *args, **kwargs):
        design_id = request.data.get("design_id")
        product_id = request.data.get("product_id")
        module_id = request.data.get("module_id")
        config = request.data.get("config", {})

        if not config.get("api_key"):
            return JsonResponse(code=500, msg="未配置 API Key")
        if not design_id:
            return JsonResponse(code=400, msg="请指定测试设计")

        # 构建消息
        from .prompt_builder import build_case_prompt
        prompt = build_case_prompt(design_id, product_id, module_id)
        messages = [{"role": "user", "content": prompt}]

        # 记录生成前的用例数量
        from apps.tms.testcase.models import TestCase
        existing_count = await TestCase.objects.filter(product_id=product_id).acount()

        async def event_stream():
            try:
                async for chunk in call_agent_stream("case_generator", messages, config, request.user):
                    yield chunk
            except (RequestAborted, GeneratorExit):
                return

            # 统计新创建的用例数量
            try:
                new_count = await TestCase.objects.filter(product_id=product_id).acount()
                created_count = new_count - existing_count

                # 自动评估
                evaluation_report = {}
                try:
                    from .evaluation import CaseSetEvaluator
                    evaluator = CaseSetEvaluator(design_id)
                    evaluation_report = evaluator.evaluate()
                    # 更新 TestDesign 的评估报告
                    from apps.tms.testdesign.models import TestDesign
                    await TestDesign.objects.filter(id=design_id).aupdate(
                        evaluation_report=evaluation_report
                    )
                except Exception as e:
                    evaluation_report = {"error": str(e)}

                yield sse_format({
                    "type": "cases_created",
                    "created_count": created_count,
                    "total_count": new_count,
                    "evaluation": evaluation_report,
                })
            except Exception as e:
                yield sse_format({
                    "type": "error",
                    "content": f"统计失败: {str(e)}",
                })

        response = StreamingHttpResponse(
            event_stream(),
            content_type="text/event-stream",
        )
        response["Cache-Control"] = "no-cache"
        response["X-Accel-Buffering"] = "no"
        return response


class EvaluateCasesView(APIView):
    """测试用例集评估接口"""
    permission_classes = [IsAuthenticated]

    def post(self, request, *args, **kwargs):
        design_id = request.data.get("design_id")
        if not design_id:
            return JsonResponse(code=400, msg="请指定测试设计")

        try:
            from .evaluation import CaseSetEvaluator
            evaluator = CaseSetEvaluator(design_id)
            report = evaluator.evaluate()

            # 更新 TestDesign 的评估报告
            from apps.tms.testdesign.models import TestDesign
            TestDesign.objects.filter(id=design_id).update(evaluation_report=report)

            return JsonResponse(data=report, msg="评估完成")
        except Exception as e:
            return JsonResponse(code=500, msg=f"评估失败: {str(e)}")


# ===== 模型配置管理 =====

class AiModelConfigViewSet(CustomModelViewSet):
    """AI模型配置管理接口"""
    queryset = AiModelConfig.objects.all()
    serializer_class = AiModelConfigSerializer
    permission_classes = [IsAuthenticated]

    def perform_create(self, serializer):
        serializer.save(creator=self.request.user)

    def perform_update(self, serializer):
        serializer.save(modifier=self.request.user)


# ===== 可观测性：Trace 查询 + 成本统计 =====

class AiTraceView(APIView):
    """
    AI 调用链路追踪查询

    GET /tools/ai/traces/?request_id=xxx  — 查询单次请求的完整调用链
    GET /tools/ai/traces/?conversation_id=xxx — 查询对话的所有 trace
    """

    permission_classes = [IsAuthenticated]

    def get(self, request, *args, **kwargs):
        from .models import AiTrace

        request_id = request.query_params.get("request_id")
        conversation_id = request.query_params.get("conversation_id")
        trace_type = request.query_params.get("trace_type")
        limit = min(int(request.query_params.get("limit", 100)), 500)

        qs = AiTrace.objects.all()

        if request_id:
            qs = qs.filter(request_id=request_id)
        elif conversation_id:
            qs = qs.filter(conversation_id=conversation_id)
        else:
            return JsonResponse(code=400, msg="请提供 request_id 或 conversation_id 参数")

        if trace_type:
            qs = qs.filter(trace_type=trace_type)

        traces = qs.order_by("request_id", "seq")[:limit]

        result = []
        for t in traces:
            result.append({
                "id": str(t.id),
                "request_id": t.request_id,
                "seq": t.seq,
                "trace_type": t.trace_type,
                "node_name": t.node_name,
                "iteration": t.iteration,
                "input_summary": t.input_summary[:200] if t.input_summary else "",
                "output_summary": t.output_summary[:200] if t.output_summary else "",
                "duration_ms": t.duration_ms,
                "status": t.status,
                "error_message": t.error_message,
                "prompt_tokens": t.prompt_tokens,
                "completion_tokens": t.completion_tokens,
                "total_tokens": t.total_tokens,
                "metadata": t.metadata,
                "create_time": t.create_time.isoformat() if t.create_time else None,
            })

        return JsonResponse(data={"traces": result, "total": len(result)}, msg="查询成功")


class AiCostStatsView(APIView):
    """
    AI 成本统计

    GET /tools/ai/cost_stats/?range=7days — 按日期范围统计成本
    GET /tools/ai/cost_stats/?group_by=agent — 按维度聚合（agent/user/date）

    返回：总 token 用量、按维度分组的 token 分布、调用次数
    """

    permission_classes = [IsAuthenticated]

    def get(self, request, *args, **kwargs):
        from .models import AiConversation, AiTrace
        from django.db.models import Sum, Count
        from datetime import datetime, timedelta

        range_str = request.query_params.get("range", "7days")
        group_by = request.query_params.get("group_by", "date")

        # 计算日期范围
        now = datetime.now()
        if range_str == "1day":
            start_date = now - timedelta(days=1)
        elif range_str == "30days":
            start_date = now - timedelta(days=30)
        elif range_str == "all":
            start_date = None
        else:  # 7days
            start_date = now - timedelta(days=7)

        # 对话级统计
        conv_qs = AiConversation.objects.all()
        if start_date:
            conv_qs = conv_qs.filter(create_time__gte=start_date)

        total_conversations = conv_qs.count()

        # 聚合 token
        agg = conv_qs.aggregate(
            total_prompt=Sum("total_prompt_tokens"),
            total_completion=Sum("total_completion_tokens"),
            total_tokens_sum=Sum("total_tokens"),
        )
        total_prompt = agg.get("total_prompt") or 0
        total_completion = agg.get("total_completion") or 0
        total_tokens = agg.get("total_tokens_sum") or 0

        # Trace 级统计（更细粒度）
        trace_qs = AiTrace.objects.all()
        if start_date:
            trace_qs = trace_qs.filter(create_time__gte=start_date)

        trace_agg = trace_qs.filter(trace_type="llm_call").aggregate(
            total_prompt=Sum("prompt_tokens"),
            total_completion=Sum("completion_tokens"),
            total_tokens_sum=Sum("total_tokens"),
            call_count=Count("id"),
        )
        llm_call_count = trace_agg.get("call_count") or 0
        tool_call_count = trace_qs.filter(trace_type="tool_call").count()
        retrieval_count = trace_qs.filter(trace_type="retrieval").count()

        # 按维度分组
        groups = []
        if group_by == "agent":
            from .models import AiAgentConfig
            for agent in AiAgentConfig.objects.all():
                agent_traces = trace_qs.filter(agent_config=agent, trace_type="llm_call")
                agent_agg = agent_traces.aggregate(
                    tokens=Sum("total_tokens"),
                    calls=Count("id"),
                )
                if (agent_agg.get("calls") or 0) > 0:
                    groups.append({
                        "key": agent.name,
                        "agent_id": str(agent.agent_id),
                        "total_tokens": agent_agg.get("tokens") or 0,
                        "call_count": agent_agg.get("calls") or 0,
                    })
        elif group_by == "user":
            from django.contrib.auth import get_user_model
            User = get_user_model()
            user_ids = conv_qs.values_list("user_id", flat=True).distinct()
            for uid in user_ids:
                user_conv = conv_qs.filter(user_id=uid)
                user_agg = user_conv.aggregate(
                    tokens=Sum("total_tokens"),
                    convs=Count("id"),
                )
                if (user_agg.get("tokens") or 0) > 0:
                    try:
                        uname = User.objects.get(id=uid).username
                    except Exception:
                        uname = str(uid)
                    groups.append({
                        "key": uname,
                        "total_tokens": user_agg.get("tokens") or 0,
                        "conversation_count": user_agg.get("convs") or 0,
                    })
        else:
            # 按日期分组
            date_qs = trace_qs.filter(trace_type="llm_call")
            if start_date:
                date_qs = date_qs.filter(create_time__gte=start_date)
            from django.db.models.functions import TruncDate
            date_groups = date_qs.annotate(
                date=TruncDate("create_time")
            ).values("date").annotate(
                tokens=Sum("total_tokens"),
                calls=Count("id"),
            ).order_by("date")
            for dg in date_groups:
                groups.append({
                    "key": dg["date"].isoformat() if dg["date"] else "",
                    "total_tokens": dg["tokens"] or 0,
                    "call_count": dg["calls"] or 0,
                })

        # 估算成本（简单模型：$0.002/1K input, $0.006/1K output）
        estimated_cost = round(
            (total_prompt / 1000 * 0.002) + (total_completion / 1000 * 0.006), 4
        )

        return JsonResponse(data={
            "range": range_str,
            "summary": {
                "total_conversations": total_conversations,
                "total_prompt_tokens": total_prompt,
                "total_completion_tokens": total_completion,
                "total_tokens": total_tokens,
                "estimated_cost_usd": estimated_cost,
                "llm_call_count": llm_call_count,
                "tool_call_count": tool_call_count,
                "retrieval_count": retrieval_count,
            },
            "groups": groups,
            "group_by": group_by,
        }, msg="统计成功")


# ===== 长期记忆管理 =====

class AiMemoryView(APIView):
    """
    AI 长期记忆管理

    GET  /tools/ai/memories/               — 查看当前用户的所有记忆
    GET  /tools/ai/memories/?active=true   — 只看活跃记忆
    GET  /tools/ai/memories/?type=preference — 按类型过滤
    DELETE /tools/ai/memories/?memory_id=xxx — 删除指定记忆
    POST /tools/ai/memories/decay/          — 手动触发记忆衰减
    """

    permission_classes = [IsAuthenticated]

    def get(self, request, *args, **kwargs):
        from .models import AiMemory

        qs = AiMemory.objects.filter(user=request.user)
        active_only = request.query_params.get("active", "").lower() == "true"
        memory_type = request.query_params.get("type")
        if active_only:
            qs = qs.filter(is_active=True)
        if memory_type:
            qs = qs.filter(memory_type=memory_type)

        qs = qs.order_by("-importance", "-create_time")[:200]

        result = []
        for m in qs:
            result.append({
                "id": str(m.id),
                "memory_type": m.memory_type,
                "content": m.content,
                "importance": m.importance,
                "access_count": m.access_count,
                "is_active": m.is_active,
                "source_conversation": str(m.source_conversation_id) if m.source_conversation_id else None,
                "create_time": m.create_time.isoformat() if m.create_time else None,
            })

        return JsonResponse(data={"memories": result, "total": len(result)}, msg="查询成功")

    def delete(self, request, *args, **kwargs):
        from .models import AiMemory

        memory_id = request.query_params.get("memory_id")
        if not memory_id:
            return JsonResponse(code=400, msg="请提供 memory_id 参数")

        deleted, _ = AiMemory.objects.filter(id=memory_id, user=request.user).delete()
        if deleted:
            return JsonResponse(msg="记忆已删除")
        return JsonResponse(code=404, msg="记忆不存在或无权删除")

    def post(self, request, *args, **kwargs):
        """手动触发记忆衰减"""
        from .memory_service import memory_service
        from asgiref.sync import async_to_sync

        action = request.data.get("action", "decay")
        if action == "decay":
            count = async_to_sync(memory_service.decay_memories)(user=request.user)
            return JsonResponse(data={"decayed_count": count}, msg=f"已标记 {count} 条记忆为不活跃")
        return JsonResponse(code=400, msg="不支持的操作")