# -*- coding: utf-8 -*-

from apps.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from apps.tms.models import Job
from apps.oms.device.serializers import DeviceSerializer
from apps.tms.testcase.serializers import TestCaseSerializer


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
    tcs = TestCaseSerializer(many=True)
    dut_ip = serializers.CharField(source='dut.ip')
    env_ip = serializers.CharField(source='env.ip')
    product_name = serializers.CharField(source='product.name')
    owner_name = serializers.CharField(source='owner.name')

    class Meta:
        model = Job
        fields = "__all__"
        read_only_fields = ["id"]


class JobCreateUpdateSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    class Meta:
        model = Job
        fields = "__all__"
        read_only_fields = ["id"]
