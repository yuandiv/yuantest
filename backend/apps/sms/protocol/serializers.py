# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.sms.models import ProtocolTest, ProtocolType, ProtocolField
from apps.tms.models import JobLog
from rest_framework import serializers


class ProtocolTestSerializer(CustomModelSerializer):
    """
    网络协议-序列化器
    """
    product = BaseNameWritableRelatedField()
    module = BaseNameWritableRelatedField()
    field = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)

    class Meta:
        model = ProtocolTest
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolTypeSerializer(CustomModelSerializer):
    """
    网络协议-序列化器
    """
    field_count = serializers.SerializerMethodField(read_only=True)

    def get_field_count(self, instance):
        return len(ProtocolField.objects.filter(protocol=instance.id))

    class Meta:
        model = ProtocolType
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolTypeTreeSelectSerializer(CustomModelSerializer):
    """
    树型协议字段表的序列化器
    """
    children = serializers.SerializerMethodField(read_only=True)

    def get_children(self, instance):
        queryset = ProtocolField.objects.filter(protocol=instance.id)
        return ProtocolFieldTreeSelectSerializer(queryset, many=True, request=self.request).data

    class Meta:
        model = ProtocolType
        fields = ('id', 'name', 'children', 'parent')
        read_only_fields = ["id"]


class ProtocolFieldSerializer(CustomModelSerializer):
    """
    网络协议字段-序列化器
    """
    protocol = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    case_count = serializers.SerializerMethodField(read_only=True)

    def get_case_count(self, instance):
        return len(ProtocolTest.objects.filter(field=instance.id))

    class Meta:
        model = ProtocolField
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolFieldTreeSelectSerializer(CustomModelSerializer):
    """
    网络协议字段-序列化器
    """
    type = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return 'K'

    class Meta:
        model = ProtocolField
        fields = ('id', 'name', 'type')
        read_only_fields = ["id"]
