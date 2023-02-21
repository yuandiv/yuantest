# -*- coding: utf-8 -*-

from apps.tms.models import Job
from utils.serializers import CustomModelSerializer
from utils.relations import (BaseNameWritableRelatedField,
                             UserNameWritableRelatedField, IPNameWritableRelatedField)


class JobListSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    class Meta:
        model = Job
        fields = "__all__"
        read_only_fields = ["id"]


class JobSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    product = BaseNameWritableRelatedField()
    dut = IPNameWritableRelatedField()
    env = IPNameWritableRelatedField()
    owner = UserNameWritableRelatedField()
    tcs = BaseNameWritableRelatedField(many=True)

    class Meta:
        model = Job
        fields = "__all__"
        read_only_fields = ["id"]
