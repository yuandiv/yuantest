# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.tms.models import TestCase
from rest_framework import serializers


class TestCaseSerializer(CustomModelSerializer):
    """
    测试用例-序列化器
    """
    product_name = serializers.CharField(source="product.name", read_only=True)
    module_name = serializers.CharField(source="module.name", read_only=True)
    requirement_name = serializers.CharField(
        source="requirement.name", read_only=True)

    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]


class TestCaseCreateUpdateSerializer(CustomModelSerializer):
    """
    测试用例-序列化器
    """
    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]


class TestCaseTreeSelectSerializer(CustomModelSerializer):
    """
    测试用例-序列化器
    """
    label = serializers.CharField(source='name')
    type = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return instance._meta.object_name

    class Meta:
        model = TestCase
        fields = ('id', 'label', 'type')
        read_only_fields = ["id"]


class TestCaseImportSerializer(CustomModelSerializer):
    """
    字段导入序列化器
    """

    def save(self, *args, **kwargs):
        return super().save(*args, **kwargs)

    def run_validation(self, data={}):
        # 把excel 数据进行格式转换
        if type(data) is dict:
            pass
        return super().run_validation(data)

    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]


class TestCaseExportSerializer(CustomModelSerializer):
    """
    字段导出序列化器
    """
    class Meta:
        model = TestCase
        fields = ('number', 'name', 'precondition', 'level',
                  'steps', 'expect', 'automation', 'autoparams', 'desc', 'remark')
