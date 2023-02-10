# -*- coding: utf-8 -*-

from apps.utils.serializers import CustomModelSerializer
from apps.pms.models import Product, Module
from apps.tms.models import TestCase
from rest_framework import serializers


class TestCaseSerializer(CustomModelSerializer):
    """
    用例详情-序列化器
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
    用例创建-序列化器
    """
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


class TestCaseImportSerializer(CustomModelSerializer):
    """
    用例导入序列化器
    """
    import_field_dict = {'number': '用例编号', 'name': '用例名称', 'product': '所属产品', 'module': '所属模块', 'type': '用例类型', 'level': '用例级别', 'stage': '适用阶段', 'isauto': '是否可自动化',
                         'precondition': '预置条件', 'step': '操作步骤', 'exp': '期望结果', 'remark': '备注'}

    def run_validation(self, data={}):
        if type(data) is dict:
            data['product'] = Product.objects.filter(
                name=data['product']).values_list('id', flat=True)[0]
            data['module'] = Module.objects.filter(
                name=data['module']).values_list('id', flat=True)[0]
            step = data['step'].split('/n')
            exp = data['exp'].split('/n')
            data['steps'] = [{'id': i+1, 'step': step[i],
                              'exp': exp[i]} for i in range(0, len(step))]
        return super().run_validation(data)

    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]


class TestCaseExportSerializer(CustomModelSerializer):
    """
    用例导出序列化器
    """
    export_field_label = ['用例编号', '用例名称', '所属产品', '所属模块', '用例类型', '用例级别', '适用阶段', '是否可自动化', '预置条件',  '操作步骤', '期望结果', '自动化参数',
                          '状态', '创建人', '创建时间', '备注']

    product_name = serializers.CharField(source="product.name", read_only=True)
    module_name = serializers.CharField(source="module.name", read_only=True)
    params = serializers.CharField(read_only=True)
    step = serializers.SerializerMethodField(read_only=True)
    exp = serializers.SerializerMethodField(read_only=True)

    def get_step(self, instance):
        content = ''
        for s in instance.steps:
            content = content + '%s.%s\n' % (s['id'], s['step'])
        return content

    def get_exp(self, instance):
        content = ''
        for s in instance.steps:
            content = content + '%s.%s\n' % (s['id'], s['exp'])
        return content

    class Meta:
        model = TestCase
        fields = ('number', 'name', 'product_name', 'module_name', 'type', 'level', 'stage', 'isauto', 'precondition', 'step', 'exp', 'params', 'status',
                  'creator_name', 'create_time', 'remark')
