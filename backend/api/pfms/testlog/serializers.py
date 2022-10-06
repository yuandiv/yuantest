# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.pfms.models import PFTestLog


class TestLogSerializer(CustomModelSerializer):
    """
    用例日志-序列化器
    """
    jobName = serializers.CharField(source='joblog.job.name')
    joblogId = serializers.CharField(source='joblog.id')
    tcNumber = serializers.CharField(source='testcase.number')
    protoName = serializers.CharField(source='testcase.field.protocol.name')
    fieldName = serializers.CharField(source='testcase.field.name')
    expect = serializers.CharField(source='testcase.expect')

    class Meta:
        model = PFTestLog
        fields = "__all__"
        read_only_fields = ["id"]


class TestLogExportSerializer(CustomModelSerializer):
    """用例日志导出"""
    tcNumber = serializers.CharField(source='testcase.number')
    protoName = serializers.CharField(source='testcase.field.protocol.name')
    fieldName = serializers.CharField(source='testcase.field.name')
    sdx = serializers.CharField(source='testcase.field.sdx')
    pcap = serializers.CharField(source='testcase.pcap')
    rule = serializers.CharField(source='testcase.rule')
    expect = serializers.CharField(source='testcase.expect')

    class Meta:
        model = PFTestLog
        fields = ('tcNumber', 'protoName', 'fieldName', 'sdx', 'pcap', 'rule', 'expect', 'actual',
                  'status', 'create_time', 'startTime', 'endTime', 'remark')
