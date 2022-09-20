# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.ptms.models import Module

class ModuleSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """

    class Meta:
        model = Module
        fields = "__all__"
        read_only_fields = ["id"]
    