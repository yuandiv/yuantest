# -*- coding: utf-8 -*-

from utils.serializers import CustomModelSerializer, WritableModelSerializer
from utils.field_util import BaseNameField, UserNameField, IPNameField
from rest_framework import serializers, status
from apps.tms.models import Job
from apps.tms.testcase.serializers import TestCaseSerializer


class JobListSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    class Meta:
        model = Job
        fields = "__all__"
        read_only_fields = ["id"]


class JobSerializer(WritableModelSerializer):
    """
    执行日志-序列化器
    """
    tcs = TestCaseSerializer(many=True)
    dut = IPNameField(read_only=True)
    env = IPNameField(read_only=True)
    product = BaseNameField(read_only=True)
    owner = UserNameField(read_only=True)

    class Meta:
        model = Job
        fields = "__all__"
        read_only_fields = ["id"]


class JobCreateSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    class Meta:
        model = Job
        fields = "__all__"
        read_only_fields = ["id"]
