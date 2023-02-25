# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField, UserNameWritableRelatedField
from rest_framework import serializers, status
from apps.pms.models import Version, Product


class VersionSerializer(CustomModelSerializer):
    """
    版本详细-序列化器
    """
    product = BaseNameWritableRelatedField()
    parent = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    owner = UserNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)

    class Meta:
        model = Version
        fields = "__all__"
        read_only_fields = ["id"]


class VersionTreeSelectSerializer(CustomModelSerializer):

    """
    树型菜单表的序列化器
    """
    label = serializers.CharField(source='name')

    class Meta:
        model = Version
        fields = ['id', 'label', 'parent']
        read_only_fields = ["id"]