# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from rest_framework import serializers
from .models import KnowledgeBase, KnowledgeDocument, DocumentChunk, KnowledgeBaseAgent


class KnowledgeBaseSerializer(CustomModelSerializer):
    """知识库-序列化器"""

    class Meta:
        model = KnowledgeBase
        fields = "__all__"
        read_only_fields = ["id", "doc_count", "vector_count"]


class KnowledgeDocumentSerializer(CustomModelSerializer):
    """知识库文档-序列化器"""

    knowledge_base_name = serializers.CharField(
        source='knowledge_base.name', read_only=True, default=None
    )
    chunk_count = serializers.IntegerField(read_only=True, default=0)

    class Meta:
        model = KnowledgeDocument
        fields = "__all__"
        read_only_fields = ["id", "word_count", "token_count", "status", "error_message"]


class DocumentChunkSerializer(CustomModelSerializer):
    """文档分块-序列化器"""

    document_title = serializers.CharField(
        source='document.title', read_only=True, default=None
    )

    class Meta:
        model = DocumentChunk
        fields = "__all__"
        read_only_fields = ["id"]


class KnowledgeBaseAgentSerializer(CustomModelSerializer):
    """知识库-智能体关联-序列化器"""

    knowledge_base_name = serializers.CharField(
        source='knowledge_base.name', read_only=True, default=None
    )
    agent_name = serializers.CharField(
        source='agent_config.name', read_only=True, default=None
    )

    class Meta:
        model = KnowledgeBaseAgent
        fields = "__all__"
        read_only_fields = ["id"]
