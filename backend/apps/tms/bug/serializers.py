# -*- coding: utf-8 -*-

from utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from apps.pms.models import Product, Module
from apps.tms.models import Bug
from utils.field_util import BaseNameField


class BugListSerializer(CustomModelSerializer):
    product_name = serializers.CharField(source="product.name", read_only=True)
    version_name = serializers.CharField(source="version.name", read_only=True)
    module_name = serializers.CharField(source="module.name", read_only=True)

    class Meta:
        model = Bug
        fields = "__all__"
        read_only_fields = ["id"]


class BugSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    product_name = serializers.CharField(source="product.name", read_only=True)
    version_name = serializers.CharField(source="version.name", read_only=True)
    module_name = serializers.CharField(source="module.name", read_only=True)
    towner_name = serializers.CharField(
        source="towner.username", read_only=True)
    downer_name = serializers.CharField(
        source="downer.username", read_only=True)
    version_name = serializers.CharField(
        source="version.name", read_only=True)
    tcs = BaseNameField(many=True, read_only=True)

    class Meta:
        model = Bug
        fields = "__all__"
        read_only_fields = ["id"]


class BugCreateUpdateSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """

    class Meta:
        model = Bug
        fields = "__all__"
        read_only_fields = ["id"]


class BugImportSerializer(CustomModelSerializer):
    """
    产品导入序列化器
    """
    import_field_dict = {'name': '模块名称',
                         'number': '产品编号', 'status': '状态', 'remark': '备注'}

    def run_validation(self, data={}):
        if type(data) is dict:
            data['number'] = Product.objects.filter(
                number=data['number']).values_list('id', flat=True)[0]
        return super().run_validation(data)

    class Meta:
        model = Bug
        fields = "__all__"
        read_only_fields = ["id"]


class BugExportSerializer(CustomModelSerializer):
    """
    产品导出序列化器
    """
    export_field_label = ['缺陷名称', '所属产品', '所属模块', '影响版本',
                          '严重性', '优先级', '测试负责人', '开发负责人', '期望解决时间', '是否线上问题', '缺陷描述', '状态', '创建人', '创建时间', '备注']

    product_name = serializers.CharField(source="product.name", read_only=True)
    module_name = serializers.CharField(source="module.name", read_only=True)
    version_name = serializers.CharField(source="version.name", read_only=True)
    owner_name = serializers.CharField(source="owner.username", read_only=True)

    class Meta:
        model = Bug
        fields = ('name', 'product_name', 'product_name', 'module_name', 'version_name', 'gravity', 'towner_name', 'downer_name', 'expClosedTime', 'isOnline', 'status',
                  'creator_name', 'create_time', 'remark')
