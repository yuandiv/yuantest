# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.ptms.models import TestLog

class TestLogSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    class Meta:
        model = TestLog
        fields = "__all__"
        read_only_fields = ["id"]
    