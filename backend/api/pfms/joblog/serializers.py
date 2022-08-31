# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.pfms.models import PFJobLog

class JobLogSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    jobName = serializers.CharField(source='job.name')
    jobGroup = serializers.CharField(source='job.group')
    jobDesc = serializers.CharField(source='job.desc')

    class Meta:
        model = PFJobLog
        fields = "__all__"
        read_only_fields = ["id"]
    