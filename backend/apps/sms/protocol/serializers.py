# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.sms.models import ProtocolType, ProtocolFolder, ProtocolField
from rest_framework import serializers


class ProtocolTypeSerializer(CustomModelSerializer):
    """
    网络协议-序列化器
    """
    parent = BaseNameWritableRelatedField()
    field_count = serializers.SerializerMethodField(read_only=True)

    def get_field_count(self, instance):
        return len(ProtocolField.objects.filter(parent=instance.id))

    class Meta:
        model = ProtocolType
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolFieldSerializer(CustomModelSerializer):
    """
    协议字段-序列化器
    """
    parent = BaseNameWritableRelatedField()

    class Meta:
        model = ProtocolField
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolFolderSerializer(CustomModelSerializer):
    """
    协议字段-序列化器
    """

    class Meta:
        model = ProtocolFolder
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolFolderTreeSelectSerializer(CustomModelSerializer):
    """
    树型协议字段表的序列化器
    """
    class Meta:
        model = ProtocolFolder
        fields = ('id', 'name', 'children', 'parent')
        read_only_fields = ["id"]
