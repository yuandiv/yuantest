# -*- coding: utf-8 -*-

from apps.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from apps.tms.job.serializers import JobSerializer
from apps.tms.jobexecution.serializers import JobExecutionSerializer
from apps.tms.models import JobLog


class JobLogListSerializer(CustomModelSerializer):
    """
    用例日志-序列化器
    """
    job_type = serializers.CharField(source='job.type')

    class Meta:
        model = JobLog
        fields = "__all__"
        read_only_fields = ["id"]


class JobLogSerializer(CustomModelSerializer):
    """
    用例日志-序列化器
    """
    job = JobSerializer()
    job_execution = JobExecutionSerializer()

    class Meta:
        model = JobLog
        fields = "__all__"
        read_only_fields = ["id"]


class JobLogCreateUpdateSerializer(CustomModelSerializer):
    """
    用例日志-序列化器
    """
    class Meta:
        model = JobLog
        fields = "__all__"
        read_only_fields = ["id"]


class JobLogExportSerializer(CustomModelSerializer):
    """用例日志导出"""
    jobName = serializers.CharField(source='job.name')

    class Meta:
        model = JobLog
        fields = ('jobName', 'actual', 'status',
                  'create_time', 'run_time', 'finished', 'remark')
