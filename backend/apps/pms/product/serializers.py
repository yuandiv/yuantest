# -*- coding: utf-8 -*-

from utils.serializers import CustomModelSerializer, WritableModelSerializer
from utils.field_util import UserNameField
from apps.pms.models import Product


class ProductSerializer(WritableModelSerializer):
    """
    执行日志-序列化器
    """
    owner = UserNameField(read_only=True)

    class Meta:
        model = Product
        fields = "__all__"
        read_only_fields = ["id"]


class ProductCreateSerializer(CustomModelSerializer):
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
    import_field_dict = {'name': '产品名称', 'number': '产品编号',
                         'type': '产品类型', 'status': '状态', 'remark': '备注'}

    class Meta:
        model = Product
        fields = "__all__"
        read_only_fields = ["id"]


class ProductExportSerializer(CustomModelSerializer):
    """
    产品导出序列化器
    """
    export_field_label = ['产品名称', '产品编号', '产品类型', '状态', '创建时间', '备注']

    class Meta:
        model = Product
        fields = ('name', 'number', 'type', 'status', 'create_time', 'remark')
