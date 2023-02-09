# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.pms.models import Product


class ProductSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    owner_name = serializers.CharField(source="owner.username", read_only=True)

    class Meta:
        model = Product
        fields = "__all__"
        read_only_fields = ["id"]


class ProductCreateUpdateSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """

    class Meta:
        model = Product
        fields = "__all__"
        read_only_fields = ["id"]


class ProductImportSerializer(CustomModelSerializer):
    """
    产品导入序列化器
    """
    import_field_dict = {'number': '产品编号',
                         'name': '产品名称', 'type': '产品类型', 'status': '状态', 'remark': '备注'}

    class Meta:
        model = Product
        fields = "__all__"
        read_only_fields = ["id"]


class ProductExportSerializer(CustomModelSerializer):
    """
    产品导出序列化器
    """
    export_field_label = ['产品编号', '产品名称', '产品类型', '状态', '创建时间', '备注']

    class Meta:
        model = Product
        fields = ('number', 'name', 'type', 'status', 'create_time', 'remark')
