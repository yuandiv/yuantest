# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.tms.models import TestLog


class TestLogSerializer(CustomModelSerializer):
    """
    用例日志-序列化器
    """
    # jobName = serializers.CharField(source='joblog.job.name')
    # joblogId = serializers.CharField(source='joblog.id')

    class Meta:
        model = TestLog
        fields = "__all__"
        read_only_fields = ["id"]


class TestLogExportSerializer(CustomModelSerializer):
    """用例日志导出"""
    jobName = serializers.CharField(source='joblog.job.name')

    class Meta:
        model = TestLog
        fields = ('jobName', 'actual', 'status',
                  'create_time', 'startTime', 'endTime', 'remark')
