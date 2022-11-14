# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.tms.models import JobLog


class JobLogSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    jobName = serializers.CharField(source='job.name')
    jobType = serializers.CharField(source='job.type')
    jobGroup = serializers.CharField(source='job.group')

    class Meta:
        model = JobLog
        fields = "__all__"
        read_only_fields = ["id"]
