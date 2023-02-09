# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.pms.models import Product, Module
from api.tms.models import TestCase
from rest_framework import serializers


class TestCaseSerializer(CustomModelSerializer):
    """
    测试用例-序列化器
    """
    product_name = serializers.CharField(source="product.name", read_only=True)
    module_name = serializers.CharField(source="module.name", read_only=True)
    req_name = serializers.CharField(source="requirement.name", read_only=True)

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
    产品导入序列化器
    """
    import_field_dict = {'number': '用例编号', 'name': '用例名称', 'precondition': '预置条件', 'level': '用例级别',
                         'steps': '操作步骤', 'expect': '期望结果', 'isauto': '是否可自动化', 'params': '自动化参数', 'remark': '备注'}

    def run_validation(self, data={}):
        if type(data) is dict:
            data['number'] = Product.objects.filter(
                number=data['number']).values_list('id', flat=True)[0]
        return super().run_validation(data)

    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]


class TestCaseExportSerializer(CustomModelSerializer):
    """
    产品导出序列化器
    """
    export_field_label = ['用例编号', '用例名称', '预置条件', '用例级别', '操作步骤', '期望结果', '是否可自动化', '自动化参数',
                          '用例描述', '备注']

    product_number = serializers.CharField(
        source="product.number", read_only=True)
    product_name = serializers.CharField(source="product.name", read_only=True)
    owner_name = serializers.CharField(source="owner.username", read_only=True)

    class Meta:
        model = TestCase
        fields = ('name', 'product_number', 'product_name', 'status',
                  'owner_name', 'create_time', 'remark')
