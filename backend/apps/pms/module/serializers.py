# -*- coding: utf-8 -*-

from apps.utils.serializers import CustomModelSerializer
from rest_framework import serializers
from apps.pms.models import Module, Product
from apps.tms.models import TestCase
from apps.tms.testcase.serializers import TestCaseTreeSelectSerializer


class ModuleSerializer(CustomModelSerializer):
    """
    产品模块-查询序列化器
    """
    product_name = serializers.CharField(source="product.name", read_only=True)
    version_name = serializers.CharField(source="version.name", read_only=True)
    owner_name = serializers.CharField(source="owner.username", read_only=True)
    parent_name = serializers.CharField(source="parent.name", read_only=True)

    class Meta:
        model = Module
        fields = "__all__"
        read_only_fields = ["id"]


class ModuleCreateUpdateSerializer(CustomModelSerializer):
    """
    产品模块-新增修改序列化器
    """
    class Meta:
        model = Module
        fields = "__all__"
        read_only_fields = ["id"]


class ModuleTreeSelectSerializer(CustomModelSerializer):
    """
    产品模块-树型菜单表的序列化器
    """
    label = serializers.CharField(source='name')
    type = serializers.SerializerMethodField(read_only=True)
    children = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return instance._meta.object_name

    def get_children(self, instance):
        children = []
        if (self.request.query_params.get(
                'showcase') == 'true'):
            queryset = TestCase.objects.filter(module=instance.id)
            children = TestCaseTreeSelectSerializer(
                queryset, many=True, request=self.request).data
        return children

    class Meta:
        model = Module
        fields = ('id', 'label', 'type', 'parent', 'children')
        read_only_fields = ["id"]


class ModuleImportSerializer(CustomModelSerializer):
    """
    模块导入序列化器
    """
    import_field_dict = {'name': '模块名称',
                         'name': '产品名称', 'status': '状态', 'remark': '备注'}

    def run_validation(self, data={}):
        if type(data) is dict:
            data['name'] = Product.objects.filter(
                number=data['name']).values_list('id', flat=True)[0]
        return super().run_validation(data)

    class Meta:
        model = Product
        fields = "__all__"
        read_only_fields = ["id"]


class ModuleExportSerializer(CustomModelSerializer):
    """
    模块导出序列化器
    """
    export_field_label = ['模块名称', '产品名称', '状态', '负责人', '创建时间', '备注']

    product_name = serializers.CharField(source="product.name", read_only=True)
    owner_name = serializers.CharField(source="owner.username", read_only=True)

    class Meta:
        model = Module
        fields = ('name', 'product_name', 'status',
                  'owner_name', 'create_time', 'remark')
