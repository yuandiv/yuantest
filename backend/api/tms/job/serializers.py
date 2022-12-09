# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.tms.models import Job
from api.oms.device.serializers import DeviceSerializer
from api.pms.product.serializers import ProductSerializer
from api.tms.testcase.serializers import TestCaseSerializer


class JobSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    dut = DeviceSerializer()
    env = DeviceSerializer()
    tcs = TestCaseSerializer(many=True)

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
