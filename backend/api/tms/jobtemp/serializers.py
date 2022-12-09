# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers
from api.tms.models import JobTemp
from api.tms.testcase.serializers import TestCaseSerializer


class JobTempSerializer(CustomModelSerializer):
    """任务序列化器"""
    product_name = serializers.CharField(source="product.name", read_only=True)
    parent_name = serializers.CharField(source="parent.name", read_only=True)
    dut_ip = serializers.CharField(source="dut.ip", read_only=True)
    env_ip = serializers.CharField(source="env.ip", read_only=True)
    owner_name = serializers.CharField(source="owner.name", read_only=True)
    tcs = TestCaseSerializer(many=True)

    class Meta:
        model = JobTemp
        fields = "__all__"
        read_only_fields = ["id"]


class JobTempCreateUpdateSerializer(CustomModelSerializer):
    """任务创建及修改序列化器"""
    class Meta:
        model = JobTemp
        fields = "__all__"
        read_only_fields = ["id"]
