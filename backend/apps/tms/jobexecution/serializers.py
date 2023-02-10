# -*- coding: utf-8 -*-

from apps.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from apps.tms.models import JobExecution


class JobExecutionSerializer(CustomModelSerializer):
    """
    用例日志-序列化器
    """
    class Meta:
        model = JobExecution
        fields = "__all__"
        read_only_fields = ["id"]
