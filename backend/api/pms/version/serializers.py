# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.pms.models import Version, Product


class VersionSerializer(CustomModelSerializer):
    """
    版本详细-序列化器
    """
    product_name = serializers.CharField(source="product.name", read_only=True)
    owner_name = serializers.CharField(source="owner.username", read_only=True)
    parent_name = serializers.CharField(source="parent.name", read_only=True)

    class Meta:
        model = Version
        fields = "__all__"
        read_only_fields = ["id"]


class VersionCerateUpdateSerializer(CustomModelSerializer):
    """
    版本创建及更新-序列化器
    """

    class Meta:
        model = Version
        fields = "__all__"
        read_only_fields = ["id"]


class VersionTreeSelectSerializer(CustomModelSerializer):

    """
    树型菜单表的序列化器
    """
    label = serializers.CharField(source='name')

    class Meta:
        model = Version
        fields = ['id', 'label', 'parent']
        read_only_fields = ["id"]


class VersionImportSerializer(CustomModelSerializer):
    """
    版本导入序列化器
    """
    import_field_dict = {'name': '版本名称',
                         'number': '产品编号', 'status': '状态', 'remark': '备注'}

    def run_validation(self, data={}):
        if type(data) is dict:
            data['number'] = Product.objects.filter(
                number=data['number']).values_list('id', flat=True)[0]
        return super().run_validation(data)

    class Meta:
        model = Version
        fields = "__all__"
        read_only_fields = ["id"]


class VersionExportSerializer(CustomModelSerializer):
    """
    版本导出序列化器
    """
    export_field_label = ['版本名称', '产品编号', '产品名称', '状态', '负责人', '创建时间', '备注']

    product_number = serializers.CharField(
        source="product.number", read_only=True)
    product_name = serializers.CharField(source="product.name", read_only=True)
    owner_name = serializers.CharField(source="owner.username", read_only=True)

    class Meta:
        model = Version
        fields = ('name', 'product_number', 'product_name', 'status',
                  'owner_name', 'create_time', 'remark')
