# -*- coding: utf-8 -*-
from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField, UserNameWritableRelatedField
from .models import TestReport
from rest_framework import serializers


class ListTestReportSerializer(CustomModelSerializer):
    """
    测试报告列表-序列化器
    """

    product = BaseNameWritableRelatedField()
    owner = UserNameWritableRelatedField()
    testplan = BaseNameWritableRelatedField()

    class Meta:
        model = TestReport
        fields = "__all__"
        read_only_fields = ["id"]


class TestReportSerializer(CustomModelSerializer):
    """
    测试报告详情-序列化器
    """

    product = BaseNameWritableRelatedField()
    owner = UserNameWritableRelatedField()
    testplan = BaseNameWritableRelatedField()

    class Meta:
        model = TestReport
        fields = "__all__"
        read_only_fields = ["id"]
