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
    # 可观测性：对话级 token 用量聚合（由 done 事件时更新）
    total_prompt_tokens = models.IntegerField(default=0, verbose_name="累计输入Token")
    total_completion_tokens = models.IntegerField(default=0, verbose_name="累计输出Token")
    total_tokens = models.IntegerField(default=0, verbose_name="累计总Token")
    # 可观测性：对话级成本估算（美元，由模型定价计算）
    estimated_cost = models.DecimalField(
        max_digits=10, decimal_places=6, default=0, verbose_name="估算成本(USD)"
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


class AiTrace(BaseModel):
    """
    可观测性：AI 调用链路追踪

    记录 Agent 执行过程中每一次有意义的操作（LLM 调用、工具调用、检索等），
    用于追踪单次请求的完整调用链、分析性能瓶颈和成本分布。

    一次用户对话请求（一个 conversation 轮次）产生多条 trace 记录，
    通过 request_id 关联，通过 seq 保证顺序。
    """

    TRACE_TYPE_CHOICES = [
        ("llm_call", "LLM调用"),
        ("tool_call", "工具调用"),
        ("retrieval", "知识库检索"),
        ("planning", "计划生成"),
        ("reflection", "结果反思"),
        ("routing", "路由判断"),
    ]

    conversation = models.ForeignKey(
        AiConversation,
        on_delete=models.CASCADE,
        related_name="traces",
        verbose_name="所属对话",
        null=True, blank=True,
    )
    request_id = models.CharField(
        max_length=64, db_index=True, verbose_name="请求追踪ID",
        help_text="同一轮对话的所有 trace 共享同一 request_id"
    )
    seq = models.IntegerField(default=0, verbose_name="序列号", help_text="同一请求内的执行顺序")
    trace_type = models.CharField(max_length=20, choices=TRACE_TYPE_CHOICES, verbose_name="追踪类型")
    node_name = models.CharField(max_length=64, default="", verbose_name="图节点名称")
    iteration = models.IntegerField(null=True, blank=True, verbose_name="迭代轮次")

    # 输入输出摘要（避免存储完整内容导致表膨胀，截取前500字符）
    input_summary = models.TextField(default="", blank=True, verbose_name="输入摘要")
    output_summary = models.TextField(default="", blank=True, verbose_name="输出摘要")

    # 性能指标
    duration_ms = models.IntegerField(default=0, verbose_name="耗时(毫秒)")
    status = models.CharField(
        max_length=20, default="success",
        choices=[("success", "成功"), ("error", "失败"), ("timeout", "超时")],
        verbose_name="执行状态",
    )
    error_message = models.TextField(default="", blank=True, verbose_name="错误信息")

    # Token 用量（仅 LLM 调用类型有值）
    prompt_tokens = models.IntegerField(default=0, verbose_name="输入Token")
    completion_tokens = models.IntegerField(default=0, verbose_name="输出Token")
    total_tokens = models.IntegerField(default=0, verbose_name="总Token")

    # 额外元数据（工具名、参数、模型名等）
    metadata = models.JSONField(default=dict, blank=True, verbose_name="元数据")

    # 关联的智能体
    agent_config = models.ForeignKey(
        AiAgentConfig, null=True, blank=True, on_delete=models.SET_NULL,
        verbose_name="智能体配置", db_constraint=False,
    )

    class Meta:
        db_table = table_prefix + "ai_trace"
        verbose_name = "AI调用追踪"
        verbose_name_plural = verbose_name
        ordering = ["request_id", "seq"]
        indexes = [
            models.Index(fields=["request_id", "seq"], name="ai_trace_request_seq_idx"),
            models.Index(fields=["trace_type"], name="ai_trace_type_idx"),
            models.Index(fields=["-create_time"], name="ai_trace_time_idx"),
        ]


class AiMemory(BaseModel):
    """
    长期记忆：跨会话的用户偏好、常用操作模式

    当对话结束时，自动提取本轮对话中的关键信息（用户偏好、常用查询模式、
    业务上下文等），生成摘要并嵌入为向量存储。下次对话时，根据当前查询
    检索相关记忆，注入 system prompt，实现跨会话记忆。

    记忆类型：
    - preference: 用户偏好（如"喜欢简洁回复"、"常用产品是XX"）
    - pattern: 操作模式（如"经常查询某类缺陷的分布"）
    - context: 业务上下文（如"当前负责XX模块的测试"）
    - fact: 事实信息（如"用户是测试组长"）
    """

    MEMORY_TYPE_CHOICES = [
        ("preference", "用户偏好"),
        ("pattern", "操作模式"),
        ("context", "业务上下文"),
        ("fact", "事实信息"),
    ]

    user = models.ForeignKey(
        to="sys.User",
        on_delete=models.CASCADE,
        db_constraint=False,
        related_name="ai_memories",
        verbose_name="所属用户",
    )
    agent_config = models.ForeignKey(
        AiAgentConfig, null=True, blank=True, on_delete=models.SET_NULL,
        verbose_name="关联智能体", db_constraint=False,
    )
    memory_type = models.CharField(
        max_length=20, choices=MEMORY_TYPE_CHOICES, default="context",
        verbose_name="记忆类型",
    )
    content = models.TextField(verbose_name="记忆内容", help_text="结构化的记忆摘要文本")
    # 向量嵌入（用于语义检索相关记忆）
    embedding = models.JSONField(null=True, blank=True, verbose_name="向量嵌入")
    # 来源对话
    source_conversation = models.ForeignKey(
        AiConversation, null=True, blank=True, on_delete=models.SET_NULL,
        related_name="memories", verbose_name="来源对话",
    )
    # 重要性权重（0-1，由 LLM 评估，影响检索排序和过期策略）
    importance = models.FloatField(default=0.5, verbose_name="重要性")
    # 访问次数（每次被检索注入时递增，用于分析记忆价值）
    access_count = models.IntegerField(default=0, verbose_name="访问次数")
    # 是否活跃（低重要性 + 低访问次数的记忆会被标记为不活跃，不再检索）
    is_active = models.BooleanField(default=True, verbose_name="是否活跃")

    class Meta:
        db_table = table_prefix + "ai_memory"
        verbose_name = "AI长期记忆"
        verbose_name_plural = verbose_name
        ordering = ["-importance", "-create_time"]
        indexes = [
            models.Index(fields=["user", "is_active"], name="ai_memory_user_active_idx"),
            models.Index(fields=["-importance"], name="ai_memory_importance_idx"),
        ]
