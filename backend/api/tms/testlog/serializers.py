# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.tms.models import TestLog


class TestLogSerializer(CustomModelSerializer):
    """
    用例日志-序列化器
    """
    jobName = serializers.CharField(source='joblog.job.name')
    joblogId = serializers.CharField(source='joblog.id')
    tcNumber = serializers.CharField(source='testcase.number')
    tcName = serializers.CharField(source='testcase.name')
    tcType = serializers.CharField(source='testcase.type')
    expect = serializers.CharField(source='testcase.expect')

    class Meta:
        model = TestLog
        fields = "__all__"
        read_only_fields = ["id"]


class TestLogExportSerializer(CustomModelSerializer):
    """用例日志导出"""
    jobName = serializers.CharField(source='joblog.job.name')
    tcNumber = serializers.CharField(source='testcase.number')
    tcName = serializers.CharField(source='testcase.name')
    expect = serializers.CharField(source='testcase.expect')

    class Meta:
        model = TestLog
        fields = ('jobName', 'tcNumber', 'tcName', 'expect', 'actual', 'status',
                  'create_time', 'startTime', 'endTime', 'remark')
