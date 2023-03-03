# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.sms.models import Interface
from rest_framework import serializers


class InterfaceSerializer(CustomModelSerializer):
    """
    接口管理-序列化器
    """
    parent = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)

    class Meta:
        model = Interface
        fields = "__all__"
        read_only_fields = ["id"]


class InterfaceTreeSelectSerializer(CustomModelSerializer):
    """
    接口管理-树型序列化器
    """
    class Meta:
        model = Interface
        fields = ('id', 'name', 'children', 'parent')
        read_only_fields = ["id"]
