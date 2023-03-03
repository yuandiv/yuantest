# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.sms.models import Protocol
from rest_framework import serializers


class ProtocolSerializer(CustomModelSerializer):
    """
    网络协议-序列化器
    """
    parent = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    field_count = serializers.SerializerMethodField(read_only=True)

    def get_field_count(self, instance):
        return len(Protocol.objects.filter(parent=instance.id))

    class Meta:
        model = Protocol
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolTreeSelectSerializer(CustomModelSerializer):
    """
    树型协议字段表的序列化器
    """
    class Meta:
        model = Protocol
        fields = ('id', 'name', 'children', 'parent')
        read_only_fields = ["id"]
