# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.ptms.models import JobLog

class JobLogSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    jobName = serializers.CharField(source='job.name')
    jobGroup = serializers.CharField(source='job.group')
    jobDesc = serializers.CharField(source='job.desc')
    protocolName = serializers.CharField(source='testcase.field.protocol.name')
    fieldName = serializers.CharField(source='testcase.field.name')
    caseNum = serializers.CharField(source='testcase.number')
    casePcap = serializers.CharField(source='testcase.pcap')
    caseRule = serializers.CharField(source='testcase.rule')
    caseExp = serializers.CharField(source='testcase.expect')

    class Meta:
        model = JobLog
        fields = "__all__"
        read_only_fields = ["id"]
    