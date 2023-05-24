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
    reqs = BaseNameWritableRelatedField(many=True,
                                        required=False, allow_empty=True, allow_null=True)
    protocol = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    ptfield = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    packet = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    pkfield = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)

    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]


class TestCaseTreeSelectSerializer(CustomModelSerializer):
    """
    用例选择-序列化器
    """
    type = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return instance._meta.object_name

    class Meta:
        model = TestCase
        fields = ('id', 'name', 'type')
        read_only_fields = ["id"]
