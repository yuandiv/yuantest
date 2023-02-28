# -*- coding: utf-8 -*-
from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.tms.models import TestCase
from rest_framework import serializers


class TestCaseSerializer(CustomModelSerializer):
    """
    用例详情-序列化器
    """
    product = BaseNameWritableRelatedField()
    module = BaseNameWritableRelatedField()
    reqs = BaseNameWritableRelatedField(many=True)

    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]


class TestCaseTreeSelectSerializer(CustomModelSerializer):
    """
    用例选择-序列化器
    """
    label = serializers.CharField(source='name')
    type = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return instance._meta.object_name

    class Meta:
        model = TestCase
        fields = ('id', 'label', 'type')
        read_only_fields = ["id"]
