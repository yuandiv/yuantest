# -*- coding: utf-8 -*-

from rest_framework import serializers
from core.serializers import CustomModelSerializer
from .models import AiConversation, AiMessage, AiMCPConfig, AiAgentConfig, AiSkillConfig, AiModelConfig


class AiMessageSerializer(CustomModelSerializer):
    """AI消息序列化器"""

    agent_config_name = serializers.CharField(
        source='agent_config.name', read_only=True, default=None
    )

    class Meta:
        model = AiMessage
        fields = [
            "id", "conversation", "role", "content", "tool_name",
            "tool_call_id", "tool_args", "tool_result", "thinking",
            "iteration", "is_final", "agent_config", "agent_config_name",
            "token_usage", "status", "create_time",
        ]
        read_only_fields = ["id"]


class AiConversationListSerializer(CustomModelSerializer):
    """AI对话列表序列化器（精简）"""

    message_count = serializers.SerializerMethodField(read_only=True)

    class Meta:
        model = AiConversation
        fields = ["id", "title", "create_time", "update_time", "message_count"]
        read_only_fields = ["id"]

    def get_message_count(self, obj):
        return obj.messages.count()


class AiConversationSerializer(CustomModelSerializer):
    """AI对话详情序列化器（含消息）"""

    messages = AiMessageSerializer(many=True, read_only=True)
    message_count = serializers.SerializerMethodField(read_only=True)

    class Meta:
        model = AiConversation
        fields = ["id", "title", "create_time", "update_time", "message_count", "messages"]
        read_only_fields = ["id"]

    def get_message_count(self, obj):
        return obj.messages.count()


class AiAgentConfigSerializer(CustomModelSerializer):
    """智能体配置序列化器"""

    class Meta:
        model = AiAgentConfig
        fields = ["id", "agent_id", "name", "description", "max_rounds", "max_iterations",
                  "max_tokens", "temperature", "system_prompt", "allowed_tools", "is_builtin", "enabled",
                  "order", "create_time", "update_time"]
        read_only_fields = ["id", "agent_id", "is_builtin"]


class AiMCPConfigSerializer(CustomModelSerializer):
    """MCP服务器配置序列化器"""

    class Meta:
        model = AiMCPConfig
        fields = ["id", "name", "server_url", "auth_type", "auth_token", "enabled", "tools_config",
                  "transport_type", "command", "args", "env", "description", "source",
                  "create_time", "update_time"]
        read_only_fields = ["id"]
        extra_kwargs = {
            "auth_token": {"write_only": True},
        }

    def validate(self, data):
        """验证：HTTP模式需要server_url，STDIO模式需要command"""
        transport_type = data.get("transport_type", "http")
        if transport_type == "http" and not data.get("server_url"):
            raise serializers.ValidationError({"server_url": "HTTP 模式下服务器 URL 不能为空"})
        if transport_type == "stdio" and not data.get("command"):
            raise serializers.ValidationError({"command": "STDIO 模式下启动命令不能为空"})
        return data


class AiSkillConfigSerializer(CustomModelSerializer):
    """AI技能配置序列化器"""

    agent_ids = serializers.PrimaryKeyRelatedField(
        queryset=AiAgentConfig.objects.all(),
        many=True, required=False, write_only=True, source="agents"
    )

    class Meta:
        model = AiSkillConfig
        fields = ["id", "name", "description", "prompt", "enabled", "is_builtin",
                  "version", "order", "agent_ids", "create_time", "update_time"]
        read_only_fields = ["id", "is_builtin"]

    def to_representation(self, instance):
        ret = super().to_representation(instance)
        ret["agent_ids"] = list(instance.agents.values_list("id", flat=True))
        return ret


class AiModelConfigSerializer(CustomModelSerializer):
    """AI模型配置序列化器"""

    class Meta:
        model = AiModelConfig
        fields = ["id", "name", "model_type", "model_name", "api_url", "api_key",
                  "is_active", "order",
                  "create_time", "update_time"]
        read_only_fields = ["id"]
        extra_kwargs = {
            "api_key": {"write_only": True},
        }
