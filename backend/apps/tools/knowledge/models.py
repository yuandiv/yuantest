# -*- coding: utf-8 -*-
from django.db import models
from core.models import BaseModel, table_prefix


class KnowledgeBase(BaseModel):
    """知识库"""

    name = models.CharField(max_length=200, verbose_name="知识库名称")
    description = models.TextField(blank=True, default="", verbose_name="描述")
    project = models.ForeignKey(
        "pms.Product",
        null=True,
        blank=True,
        on_delete=models.SET_NULL,
        verbose_name="所属项目",
        db_constraint=False,
    )
    embedding_engine = models.CharField(
        max_length=50,
        default="openai",
        choices=[("openai", "OpenAI"), ("ollama", "Ollama"), ("local", "本地模型")],
        verbose_name="嵌入引擎",
    )
    embedding_model = models.CharField(
        max_length=200, default="text-embedding-3-small", verbose_name="嵌入模型"
    )
    embedding_api_url = models.CharField(
        max_length=500, blank=True, default="", verbose_name="嵌入API地址"
    )
    embedding_api_key = models.TextField(
        blank=True, default="", verbose_name="嵌入API密钥"
    )
    embedding_dimensions = models.IntegerField(
        null=True, blank=True, verbose_name="嵌入维度"
    )
    chunk_size = models.IntegerField(default=1000, verbose_name="分块大小")
    chunk_overlap = models.IntegerField(default=20, verbose_name="分块重叠")
    similarity_threshold = models.FloatField(default=0.25, verbose_name="相似性阈值")
    top_k = models.IntegerField(default=4, verbose_name="返回文档数")
    is_default = models.BooleanField(default=False, verbose_name="是否默认知识库")
    doc_count = models.IntegerField(default=0, verbose_name="文档数量")
    vector_count = models.IntegerField(default=0, verbose_name="向量数量")

    def __str__(self):
        return self.name

    class Meta:
        db_table = table_prefix + "knowledge_base"
        verbose_name = "知识库"
        verbose_name_plural = verbose_name
        ordering = ["-create_time"]


class KnowledgeDocument(BaseModel):
    """知识库文档"""

    knowledge_base = models.ForeignKey(
        KnowledgeBase,
        on_delete=models.CASCADE,
        related_name="documents",
        verbose_name="所属知识库",
    )
    source_type = models.CharField(
        max_length=20,
        choices=[
            ("online", "在线文档"),
            ("offline", "离线文档"),
            ("url", "网页URL"),
            ("text", "纯文本"),
        ],
        verbose_name="来源类型",
    )
    source_id = models.UUIDField(null=True, blank=True, verbose_name="源文档ID")
    title = models.CharField(max_length=500, verbose_name="文档标题")
    content = models.TextField(verbose_name="原始文本内容")
    word_count = models.IntegerField(default=0, verbose_name="字数")
    token_count = models.IntegerField(default=0, verbose_name="Token估算数")
    status = models.CharField(
        max_length=20,
        default="pending",
        choices=[
            ("pending", "待处理"),
            ("processing", "处理中"),
            ("completed", "已完成"),
            ("failed", "处理失败"),
        ],
        verbose_name="处理状态",
    )
    error_message = models.TextField(blank=True, default="", verbose_name="错误信息")
    last_synced = models.DateTimeField(
        null=True, blank=True, verbose_name="最后同步时间"
    )

    def __str__(self):
        return self.title

    class Meta:
        db_table = table_prefix + "knowledge_document"
        verbose_name = "知识库文档"
        verbose_name_plural = verbose_name
        ordering = ["-create_time"]


class DocumentChunk(BaseModel):
    """文档分块"""

    document = models.ForeignKey(
        KnowledgeDocument,
        on_delete=models.CASCADE,
        related_name="chunks",
        verbose_name="所属文档",
    )
    chunk_index = models.IntegerField(verbose_name="分块序号")
    content = models.TextField(verbose_name="分块内容")
    token_count = models.IntegerField(default=0, verbose_name="Token数")
    vector_id = models.CharField(max_length=200, verbose_name="向量数据库中的ID")
    metadata = models.JSONField(default=dict, verbose_name="元数据")
    embedding_hash = models.CharField(
        max_length=64, blank=True, default="", verbose_name="嵌入哈希"
    )

    class Meta:
        db_table = table_prefix + "knowledge_document_chunk"
        verbose_name = "文档分块"
        verbose_name_plural = verbose_name
        ordering = ["document", "chunk_index"]


class KnowledgeBaseAgent(BaseModel):
    """知识库-智能体关联"""

    knowledge_base = models.ForeignKey(
        KnowledgeBase,
        on_delete=models.CASCADE,
        related_name="agent_bindings",
        verbose_name="知识库",
    )
    agent_config = models.ForeignKey(
        "tools.AiAgentConfig",
        on_delete=models.CASCADE,
        related_name="knowledge_bindings",
        verbose_name="智能体",
        db_constraint=False,
    )
    priority = models.IntegerField(default=0, verbose_name="优先级")
    search_mode = models.CharField(
        max_length=20,
        default="auto",
        choices=[("auto", "自动"), ("always", "始终搜索"), ("never", "不搜索")],
        verbose_name="搜索模式",
    )

    class Meta:
        db_table = table_prefix + "knowledge_base_agent"
        verbose_name = "知识库-智能体关联"
        verbose_name_plural = verbose_name
        unique_together = ("knowledge_base", "agent_config")
