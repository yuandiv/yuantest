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
from .models import AiConversation, AiMessage, AiMCPConfig, AiAgentConfig, AiSkillConfig
from .serializers import (
    AiConversationSerializer, AiConversationListSerializer,
    AiMessageSerializer, AiMCPConfigSerializer, AiAgentConfigSerializer,
    AiSkillConfigSerializer,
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


class AiChatView(AsyncAPIView):
    """AI助手对话接口"""

    permission_classes = [IsAuthenticated]

    async def post(self, request, *args, **kwargs):
        messages = request.data.get("messages", [])
        config = request.data.get("config", {})
        conversation_id = request.data.get("conversation_id")
        agent_type = request.data.get("agent_type", "chat")
        selected_skills = request.data.get("selected_skills", [])
        user = request.user

        # 检查对话轮次限制
        max_rounds = None
        try:
            from .models import AiAgentConfig
            agent_config = await AiAgentConfig.objects.filter(agent_type=agent_type).afirst()
            if agent_config:
                max_rounds = agent_config.max_rounds
                # 将 max_iterations 注入 config
                config["max_iterations"] = agent_config.max_iterations
        except Exception:
            pass

        # 注入 Skill 路由提示词到 config
        try:
            skill_prompt = ""
            if selected_skills:
                skill_prompt = SkillManager.build_selected_skills_prompt(selected_skills)
            if not skill_prompt:
                skill_prompt = SkillManager.build_auto_routing_prompt(agent_type)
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
                    agent_type=agent_type,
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

            try:
                async for chunk in call_agent_stream(agent_type, messages, config, user, cancel_event):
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
                                            agent_type=agent_type,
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
                                            agent_type=agent_type,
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
                                        agent_type=agent_type,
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
                                        agent_type=agent_type,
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
                                elif data.get("type") == "done":
                                    # AI 回复完成，保存 AI 消息
                                    if ai_content:
                                        await AiMessage.objects.acreate(
                                            conversation=conversation,
                                            role="assistant",
                                            content=ai_content,
                                            iteration=data.get("iteration"),
                                            is_final=True,
                                            agent_type=agent_type,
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
                                elif data.get("type") == "error":
                                    if ai_content:
                                        await AiMessage.objects.acreate(
                                            conversation=conversation,
                                            role="assistant",
                                            content=ai_content,
                                            agent_type=agent_type,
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

        if not api_url:
            return JsonResponse(code=400, msg="API 地址不能为空")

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


# ===== 需求智能导入/分析 =====

# 预览令牌临时存储（生产环境应使用 Redis）
_preview_store = {}

REQUIREMENT_IMPORT_TEMPLATE_FIELDS = (
    "name", "product", "module", "owner", "priority",
    "origin", "classify", "desc", "criteria", "remark",
)

REQUIREMENT_EXTRACT_PROMPT = """你是一个专业的需求分析师。请从以下文档内容中提取需求，输出为JSON数组。

## 需求模型字段定义
- name: 需求名称（必填，简洁描述需求功能）
- desc: 需求描述（详细说明功能、场景、约束）
- criteria: 验收标准（可验证的通过条件，每行一条）
- priority: 优先级（0-紧急, 1-高, 2-中, 3-低）
- classify: 分类（0-功能, 1-性能, 2-安全, 3-兼容性, 4-可用性）
- origin: 来源（0-客户需求, 1-内部需求, 2-市场需求, 3-合规需求）
- remark: 备注

## 提取规则
1. 每个独立功能点提取为一条需求
2. 对于只有简短描述的需求，自动展开生成详细的desc和criteria
3. desc应包含：功能说明、适用场景、约束条件
4. criteria应包含：功能验收条件、性能验收条件（如适用）
5. 根据需求内容推断合理的priority和classify
6. 如果文档中包含表格，每行通常对应一条需求

## 文档内容
{content}

请输出JSON数组，每个元素对应一条需求。仅输出JSON，不要输出其他内容。"""

REQUIREMENT_ENRICH_PROMPT = """你是一个专业的需求分析师。以下需求列表中部分字段为空，请根据需求名称和已有内容补全空缺字段。

## 需要补全的需求
{requirements}

## 补全规则
1. 对于desc为空或过短的需求，根据name展开生成详细描述（功能说明、适用场景、约束条件）
2. 对于criteria为空的需求，根据name和desc生成可验证的验收标准（每行一条）
3. 对于priority/classify/origin为空的需求，根据内容推断合理值
4. 保留已有字段内容不变，仅补全空缺字段
5. 输出完整的JSON数组（包含所有需求，含未修改的）

请输出补全后的完整JSON数组。仅输出JSON，不要输出其他内容。"""


class AiRequirementImportView(AsyncAPIView):
    """需求智能导入接口"""
    permission_classes = [IsAuthenticated]

    async def post(self, request, *args, **kwargs):
        action = request.data.get("action", "parse")

        if action == "parse":
            return await self._parse(request)
        elif action == "confirm":
            return await self._confirm(request)
        else:
            return JsonResponse(code=400, msg=f"无效的 action: {action}")

    async def _parse(self, request):
        """解析阶段：上传文件，返回提取结果供预览"""
        file = request.FILES.get("file")
        product_id = request.data.get("product_id")
        config = request.data.get("config", {})
        options = request.data.get("options", {})
        ai_enrich = options.get("ai_enrich", True)

        if not file:
            return JsonResponse(code=400, msg="请上传文件")
        if not product_id:
            return JsonResponse(code=400, msg="请选择产品")
        if not config.get("api_key"):
            return JsonResponse(code=500, msg="未配置 API Key")

        async def event_stream():
            from .document_parser import DocumentParser
            from .requirement_tools import _check_requirement_duplicates

            # 1. 解析文档
            yield sse_format({"type": "parse_start", "filename": file.name})

            try:
                parser = DocumentParser()
                result = await asyncio.to_thread(parser.parse, file)
            except (ValueError, ImportError) as e:
                yield sse_format({"type": "error", "content": str(e)})
                return

            file_type = result["file_type"]
            yield sse_format({
                "type": "parse_progress",
                "content": f"文件解析完成，类型: {'结构化' if file_type == 'structured' else '非结构化'}",
            })

            requirements = []
            ai_enriched_fields = {}

            if file_type == "structured":
                # 结构化文件：模板匹配
                match_result = DocumentParser.match_template(
                    result["headers"], REQUIREMENT_IMPORT_TEMPLATE_FIELDS
                )
                yield sse_format({
                    "type": "template_match",
                    "matched": match_result["matched"],
                    "fields": match_result["matched_fields"],
                    "missing": match_result["missing_fields"],
                    "extra": match_result["extra_fields"],
                })

                # 应用字段映射
                field_mapping = match_result["field_mapping"]
                for row in result["rows"]:
                    mapped = {}
                    for header, value in row.items():
                        target_field = field_mapping.get(header)
                        if target_field:
                            mapped[target_field] = value
                        else:
                            mapped[header] = value
                    requirements.append(mapped)

                # 检查是否需要 AI 补全
                needs_enrichment = False
                for idx, req in enumerate(requirements):
                    enriched = []
                    if not req.get("desc") or len(req.get("desc", "").strip()) < 10:
                        enriched.append("desc")
                    if not req.get("criteria") or len(req.get("criteria", "").strip()) < 10:
                        enriched.append("criteria")
                    if not req.get("priority"):
                        enriched.append("priority")
                    if not req.get("classify"):
                        enriched.append("classify")
                    if enriched:
                        ai_enriched_fields[str(idx)] = enriched
                        needs_enrichment = True

                if needs_enrichment and ai_enrich:
                    yield sse_format({"type": "parse_progress", "content": "正在AI补全空缺字段..."})
                    requirements = await self._enrich_requirements(requirements, config)
            else:
                # 非结构化文件：AI 全量提取
                yield sse_format({"type": "parse_progress", "content": "正在AI提取需求..."})
                requirements = await self._extract_requirements(result["raw_text"], config)
                # 所有字段都是 AI 生成的
                for idx in range(len(requirements)):
                    ai_enriched_fields[str(idx)] = ["desc", "criteria"]

            # 去重检测
            req_names = [r.get("name", "") for r in requirements if r.get("name")]
            duplicates = []
            if req_names and product_id:
                dup_result = await asyncio.to_thread(
                    _check_requirement_duplicates,
                    {"product_id": product_id, "requirement_names": req_names},
                )
                duplicates = dup_result.get("duplicates", [])

            # 生成预览令牌
            preview_token = str(uuid.uuid4())
            _preview_store[preview_token] = {
                "requirements": requirements,
                "product_id": product_id,
            }

            yield sse_format({
                "type": "extract_result",
                "requirements": requirements,
                "ai_enriched_fields": ai_enriched_fields,
            })
            yield sse_format({"type": "duplicate_check", "duplicates": duplicates})
            yield sse_format({"type": "done", "preview_token": preview_token})

        response = StreamingHttpResponse(event_stream(), content_type="text/event-stream")
        response["Cache-Control"] = "no-cache"
        response["X-Accel-Buffering"] = "no"
        return response

    async def _confirm(self, request):
        """确认阶段：用户确认后批量创建需求"""
        preview_token = request.data.get("preview_token")
        requirements = request.data.get("requirements", [])
        duplicate_actions = request.data.get("duplicate_actions", {})

        # 验证预览令牌
        preview_data = _preview_store.pop(preview_token, None)
        if not preview_data and not requirements:
            return JsonResponse(code=400, msg="预览已过期，请重新解析")

        product_id = preview_data.get("product_id") if preview_data else request.data.get("product_id")
        if not requirements and preview_data:
            requirements = preview_data.get("requirements", [])

        from apps.pms.requirement.models import Requirement

        success = 0
        failed = 0
        skipped = 0
        errors = []

        for req_data in requirements:
            name = req_data.get("name", "").strip()
            if not name:
                failed += 1
                errors.append({"name": "", "error": "需求名称为空"})
                continue

            # 检查重复处理方式
            action = duplicate_actions.get(name, "create")
            if action == "skip":
                skipped += 1
                continue

            try:
                if action == "override":
                    # 覆盖已有需求
                    existing = await Requirement.objects.filter(
                        name=name, product_id=product_id
                    ).afirst()
                    if existing:
                        existing.desc = req_data.get("desc", existing.desc)
                        existing.criteria = req_data.get("criteria", existing.criteria)
                        existing.priority = req_data.get("priority", existing.priority)
                        existing.classify = req_data.get("classify", existing.classify)
                        existing.origin = req_data.get("origin", existing.origin)
                        existing.remark = req_data.get("remark", existing.remark)
                        await existing.asave()
                        success += 1
                        continue

                # 创建新需求
                await Requirement.objects.acreate(
                    name=name,
                    product_id=product_id,
                    module_id=req_data.get("module_id"),
                    owner_id=req_data.get("owner_id"),
                    priority=req_data.get("priority", "2"),
                    classify=req_data.get("classify", "0"),
                    origin=req_data.get("origin", "0"),
                    desc=req_data.get("desc", ""),
                    criteria=req_data.get("criteria", ""),
                    remark=req_data.get("remark", ""),
                    creator=request.user,
                )
                success += 1
            except Exception as e:
                failed += 1
                errors.append({"name": name, "error": str(e)})

        return JsonResponse(data={
            "success": success,
            "failed": failed,
            "skipped": skipped,
            "errors": errors,
        }, msg="导入完成")

    async def _extract_requirements(self, content: str, config: dict) -> list:
        """使用 AI 从非结构化文本中提取需求"""
        from .llm_service import LLMService
        from .utils import safe_json_loads

        llm = LLMService(config)
        prompt = REQUIREMENT_EXTRACT_PROMPT.format(content=content[:8000])
        messages = [{"role": "user", "content": prompt}]

        try:
            response = await llm.chat(messages, temperature=0.2)
            result = safe_json_loads(response["content"])
            if isinstance(result, list):
                return result
            return []
        except Exception:
            return []

    async def _enrich_requirements(self, requirements: list, config: dict) -> list:
        """使用 AI 补全空缺字段"""
        from .llm_service import LLMService
        from .utils import safe_json_loads

        llm = LLMService(config)
        req_json = json.dumps(requirements, ensure_ascii=False, indent=2)
        prompt = REQUIREMENT_ENRICH_PROMPT.format(requirements=req_json[:8000])
        messages = [{"role": "user", "content": prompt}]

        try:
            response = await llm.chat(messages, temperature=0.2)
            result = safe_json_loads(response["content"])
            if isinstance(result, list):
                return result
            return requirements
        except Exception:
            return requirements


class AiRequirementAnalysisView(AsyncAPIView):
    """需求智能分析接口"""
    permission_classes = [IsAuthenticated]

    async def post(self, request, *args, **kwargs):
        requirement_ids = request.data.get("requirement_ids", [])
        product_id = request.data.get("product_id")
        analysis_types = request.data.get("analysis_types", [])
        config = request.data.get("config", {})

        if not config.get("api_key"):
            return JsonResponse(code=500, msg="未配置 API Key")

        if not requirement_ids and not product_id:
            return JsonResponse(code=400, msg="请选择需求或产品")

        # 构建分析请求消息
        analysis_desc = "、".join(analysis_types) if analysis_types else "完整性、一致性、可测试性、隐含需求挖掘、覆盖度、风险评估、质量评分"

        if requirement_ids:
            req_desc = f"需求ID列表: {', '.join(str(rid) for rid in requirement_ids)}"
        else:
            req_desc = f"产品ID: {product_id}（分析该产品下所有需求）"

        user_message = (
            f"请对以下需求进行智能分析。\n\n"
            f"分析范围: {req_desc}\n"
            f"分析维度: {analysis_desc}\n\n"
            f"请按以下步骤执行：\n"
            f"1. 使用 query_objects 查询待分析的需求列表\n"
            f"2. 对每个需求使用 analyze_data(analysis_type='requirement_quality') 获取客观质量指标\n"
            f"3. 使用 discover_implicit_requirements 挖掘隐含需求\n"
            f"4. 使用 analyze_data(analysis_type='requirement_coverage') 分析覆盖度\n"
            f"5. 综合分析，输出结构化结果和 Markdown 报告"
        )

        messages = [{"role": "user", "content": user_message}]

        # 收集分析内容，用于保存到数据库
        collected_content = ""
        collected_thinking = ""

        async def event_stream():
            nonlocal collected_content, collected_thinking

            try:
                async for chunk in call_agent_stream(
                    "requirement_analyzer", messages, config, request.user
                ):
                    # 收集内容用于保存
                    if chunk.startswith("data: "):
                        try:
                            data = json.loads(chunk[6:].strip())
                            if data.get("type") == "content":
                                collected_content += data.get("content", "")
                            elif data.get("type") == "thinking":
                                collected_thinking += data.get("content", "")
                            elif data.get("type") == "done":
                                # 分析完成，保存到数据库
                                await self._save_analysis(
                                    product_id=product_id,
                                    requirement_ids=requirement_ids,
                                    analysis_types=analysis_types,
                                    report=collected_content,
                                    user=request.user,
                                )
                        except (json.JSONDecodeError, KeyError):
                            pass
                    yield chunk
            except (RequestAborted, GeneratorExit):
                return

        response = StreamingHttpResponse(event_stream(), content_type="text/event-stream")
        response["Cache-Control"] = "no-cache"
        response["X-Accel-Buffering"] = "no"
        return response

    async def _save_analysis(self, product_id, requirement_ids, analysis_types, report, user):
        """将分析结果保存到数据库"""
        from apps.pms.requirement.analysis_models import RequirementAnalysis
        from apps.pms.requirement.models import Requirement

        try:
            if not product_id and requirement_ids:
                req = await Requirement.objects.filter(id__in=requirement_ids).afirst()
                if req:
                    product_id = req.product_id

            analysis = await RequirementAnalysis.objects.acreate(
                product_id=product_id,
                analysis_types=analysis_types or ["completeness", "consistency", "testability", "implicit", "coverage", "risk", "quality_score"],
                report=report,
                summary=report[:200] if report else "",
                status="completed",
                creator=user,
            )

            if requirement_ids:
                await analysis.requirements.aset(requirement_ids)

        except Exception as e:
            import logging
            logging.getLogger(__name__).error(f"保存分析结果失败: {e}")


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
