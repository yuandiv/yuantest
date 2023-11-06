# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from rest_framework import serializers, status
from apps.tms.job.serializers import JobSerializer
from apps.tms.jobexecution.serializers import JobExecutionSerializer
from apps.tms.models import JobLog
from apps.sys.models import Users


class JobLogListSerializer(CustomModelSerializer):
    """
    用例日志-序列化器
    """
    job = BaseNameWritableRelatedField()
    job_type = serializers.CharField(source='job.type')
    executor_name = serializers.SerializerMethodField(read_only=True)
    analyser_name = serializers.SerializerMethodField(read_only=True)

    def get_executor_name(self, instance):
        if not hasattr(instance, 'executor'):
            return None
        queryset = Users.objects.filter(
            id=instance.executor).values_list('name', flat=True).first()
        if queryset:
            return queryset
        return None
    
    def get_analyser_name(self, instance):
        if not hasattr(instance, 'analyser'):
            return None
        queryset = Users.objects.filter(
            id=instance.analyser).values_list('name', flat=True).first()
        if queryset:
            return queryset
        return None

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
    job = BaseNameWritableRelatedField()
    class Meta:
        model = JobLog
        fields = "__all__"
        read_only_fields = ["id"]
