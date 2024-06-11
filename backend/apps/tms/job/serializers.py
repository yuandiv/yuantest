# -*- coding: utf-8 -*-

from apps.tms.models import Job, JobExecution
from rest_framework.serializers import SerializerMethodField
from core.serializers import CustomModelSerializer
from core.relations import (BaseNameWritableRelatedField,
                            UserNameWritableRelatedField)


class JobListSerializer(CustomModelSerializer):
    """
    任务列表-序列化器
    """
    job_execution = SerializerMethodField()

    def get_job_execution(self, instance):
        job_execution = JobExecution.objects.filter(job=instance.id).first()
        return str(job_execution.id) if job_execution else ''

    class Meta:
        model = Job
        fields = "__all__"
        read_only_fields = ["id"]


class JobSerializer(CustomModelSerializer):
    """
    任务详情-序列化器
    """
    product = BaseNameWritableRelatedField()
    owner = UserNameWritableRelatedField()
    env = BaseNameWritableRelatedField()
    tcs = BaseNameWritableRelatedField(many=True)
    runners = BaseNameWritableRelatedField(many=True)
    job_execution = SerializerMethodField()

    def get_job_execution(self, instance):
        job_execution = JobExecution.objects.filter(job=instance.id).first()
        return str(job_execution.id) if job_execution else ''

    class Meta:
        model = Job
        fields = "__all__"
        read_only_fields = ["id"]
