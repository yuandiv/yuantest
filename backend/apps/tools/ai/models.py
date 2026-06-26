# -*- coding: utf-8 -*-

import uuid

from django.db import models
from core.models import BaseModel, table_prefix


class AiConversation(BaseModel):
    """AI对话"""

    title = models.CharField(max_length=256, default="新对话", verbose_name="对话标题")
    user = models.ForeignKey(
        to="sys.User",
        on_delete=models.CASCADE,
        db_constraint=False,
        related_name="ai_conversations",
        verbose_name="所属用户",
    )

    class Meta:
        db_table = table_prefix + "ai_conversation"
        verbose_name = "AI对话"
        verbose_name_plural = verbose_name
        ordering = ["-update_time"]


class AiMessage(BaseModel):
    """AI对话消息"""

    conversation = models.ForeignKey(
        to=AiConversation,
        on_delete=models.CASCADE,
        related_name="messages",
        verbose_name="所属对话",
    )
    role = models.CharField(max_length=32, verbose_name="角色")
    content = models.TextField(default="", verbose_name="消息内容")
    tool_name = models.CharField(max_length=128, null=True, blank=True, verbose_name="工具名称")
    # 新增字段
    tool_call_id = models.CharField(max_length=128, null=True, blank=True, verbose_name="工具调用ID")
    tool_args = models.JSONField(null=True, blank=True, verbose_name="工具参数")
    tool_result = models.JSONField(null=True, blank=True, verbose_name="工具返回结果")
    thinking = models.TextField(default="", blank=True, verbose_name="思考链内容")
    iteration = models.IntegerField(null=True, blank=True, verbose_name="迭代轮次")
    is_final = models.BooleanField(default=False, verbose_name="是否最终回复")
    agent_config = models.ForeignKey(
        "AiAgentConfig", null=True, blank=True, on_delete=models.SET_NULL,
        verbose_name="智能体配置", db_constraint=False,
    )
    token_usage = models.JSONField(null=True, blank=True, verbose_name="Token用量")
    status = models.CharField(
        max_length=32, null=True, blank=True,
        verbose_name="轮次状态",
        help_text="仅 role=user 的消息有此字段：completed/stopped/error"
    )

    class Meta:
        db_table = table_prefix + "ai_message"
        verbose_name = "AI对话消息"
        verbose_name_plural = verbose_name
        ordering = ["create_time"]


class AiAgentConfig(BaseModel):
    """智能体配置"""

    agent_id = models.UUIDField(default=uuid.uuid4, unique=True, editable=False, verbose_name="智能体唯一ID")
    name = models.CharField(max_length=128, verbose_name="智能体名称")
    description = models.TextField(default="", blank=True, verbose_name="描述")
    max_rounds = models.IntegerField(default=20, verbose_name="最大对话轮次")
    max_iterations = models.IntegerField(default=10, verbose_name="最大Agent Loop迭代次数")
    system_prompt = models.TextField(default="", blank=True, verbose_name="系统提示词")
    allowed_tools = models.JSONField(default=list, blank=True, verbose_name="可用工具列表（空=全部可用）")
    is_builtin = models.BooleanField(default=False, verbose_name="是否内置")
    enabled = models.BooleanField(default=True, verbose_name="是否启用")
    max_tokens = models.IntegerField(default=4096, verbose_name="最大Token")
    temperature = models.FloatField(default=0.7, verbose_name="温度")
    order = models.IntegerField(default=0, verbose_name="排序权重")

    class Meta:
        db_table = table_prefix + "ai_agent_config"
        verbose_name = "智能体配置"
        verbose_name_plural = verbose_name
        ordering = ["order", "id"]
        constraints = [
            models.UniqueConstraint(
                fields=["name", "is_builtin"],
                name="unique_builtin_agent_name",
                condition=models.Q(is_builtin=True),
                violation_error_message="同名内置智能体已存在",
            ),
        ]


class AiMCPConfig(BaseModel):
    """MCP服务器配置"""

    name = models.CharField(max_length=128, verbose_name="服务器名称", unique=True)
    server_url = models.URLField(verbose_name="服务器URL", blank=True, default="")
    auth_type = models.CharField(max_length=32, default="none", verbose_name="认证类型",
                                 choices=[("none", "无认证"), ("bearer", "Bearer Token"), ("apikey", "API Key")])
    auth_token = models.TextField(blank=True, default="", verbose_name="认证令牌")
    enabled = models.BooleanField(default=True, verbose_name="是否启用")
    tools_config = models.JSONField(default=dict, verbose_name="工具配置")
    transport_type = models.CharField(max_length=10, default="http", verbose_name="传输协议",
                                      choices=[("http", "HTTP"), ("stdio", "STDIO")])
    command = models.CharField(max_length=500, blank=True, default="", verbose_name="启动命令")
    args = models.JSONField(default=list, blank=True, verbose_name="命令参数")
    env = models.JSONField(default=dict, blank=True, verbose_name="环境变量")
    description = models.TextField(blank=True, default="", verbose_name="描述")
    source = models.CharField(max_length=10, default="manual", verbose_name="来源",
                              choices=[("builtin", "内置"), ("manual", "手动")])

    class Meta:
        db_table = table_prefix + "ai_mcp_config"
        verbose_name = "MCP服务器配置"
        verbose_name_plural = verbose_name
        ordering = ["-create_time"]


class AiQualityStandard(BaseModel):
    """AI质量标准配置"""

    name = models.CharField(max_length=200, verbose_name="标准名称")
    version = models.CharField(max_length=20, default="1.0", verbose_name="版本号")
    description = models.TextField(default="", blank=True, verbose_name="描述")
    is_active = models.BooleanField(default=False, verbose_name="是否启用")
    config = models.JSONField(default=dict, verbose_name="标准配置JSON")

    class Meta:
        db_table = table_prefix + "ai_quality_standard"
        verbose_name = "AI质量标准"
        verbose_name_plural = verbose_name
        ordering = ["-create_time"]


class AiSkillConfig(BaseModel):
    """AI技能配置"""

    name = models.CharField(max_length=100, verbose_name="Skill名称", unique=True)
    description = models.TextField(blank=True, default="", verbose_name="描述")
    prompt = models.TextField(verbose_name="Skill指令（给AI的prompt）")
    enabled = models.BooleanField(default=True, verbose_name="是否启用")
    is_builtin = models.BooleanField(default=False, verbose_name="是否内置")
    version = models.CharField(max_length=20, blank=True, default="1.0.0", verbose_name="版本号")
    order = models.IntegerField(default=0, verbose_name="排序权重")
    agents = models.ManyToManyField("AiAgentConfig", blank=True, related_name="skills", verbose_name="关联智能体")

    class Meta:
        db_table = table_prefix + "ai_skill_config"
        verbose_name = "AI技能配置"
        verbose_name_plural = verbose_name
        ordering = ["order", "id"]


class AiModelConfig(BaseModel):
    """AI模型配置（视觉 / 嵌入 / 推理 / 工具）"""
    MODEL_TYPE_CHOICES = [
        ("vision", "视觉"),
        ("embedding", "嵌入"),
        ("reasoning", "推理"),
        ("tool", "工具"),
    ]

    name = models.CharField(max_length=128, verbose_name="显示名称")
    model_type = models.JSONField(
        default=list, blank=True, verbose_name="模型类型",
        help_text="多选：vision(视觉)、embedding(嵌入)、reasoning(推理)、tool(工具)"
    )
    model_name = models.CharField(max_length=200, verbose_name="模型名称")
    api_url = models.CharField(max_length=500, verbose_name="API地址")
    api_key = models.TextField(blank=True, default="", verbose_name="API密钥")
    is_active = models.BooleanField(default=True, verbose_name="是否启用")
    order = models.IntegerField(default=0, verbose_name="排序权重")

    class Meta:
        db_table = table_prefix + "ai_model_config"
        verbose_name = "AI模型配置"
        verbose_name_plural = verbose_name
        ordering = ["model_type", "order", "id"]

    def __str__(self):
        return f"{self.name} ({self.get_model_type_display()})"
