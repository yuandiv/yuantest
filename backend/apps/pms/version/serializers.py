# -*- coding: utf-8 -*-

from utils.serializers import CustomModelSerializer, WritableModelSerializer
from utils.field_util import BaseNameField, UserNameField
from rest_framework import serializers, status
from apps.pms.models import Version, Product


class VersionSerializer(WritableModelSerializer):
    """
    版本详细-序列化器
    """
    product = BaseNameField(read_only=True)
    parent = BaseNameField(read_only=True)
    owner = UserNameField(read_only=True)

    class Meta:
        model = Version
        fields = "__all__"
        read_only_fields = ["id"]


class VersionCerateSerializer(CustomModelSerializer):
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
                         'product': '产品名称', 'source': '源码地址', 'download': '下载地址', 'status': '状态', 'remark': '备注'}

    def run_validation(self, data={}):
        if type(data) is dict:
            data['product'] = Product.objects.filter(
                name=data['product']).values_list('id', flat=True)[0]
        return super().run_validation(data)

    class Meta:
        model = Version
        fields = "__all__"
        read_only_fields = ["id"]


class VersionExportSerializer(CustomModelSerializer):
    """
    版本导出序列化器
    """
    export_field_label = ['版本名称', '产品名称', '源码地址',
                          '下载地址', '状态', '负责人', '创建时间', '备注']
    owner = serializers.SlugRelatedField(slug_field='username', read_only=True)
    product = serializers.SlugRelatedField(slug_field='name', read_only=True)

    class Meta:
        model = Version
        fields = ('name', 'product', 'source', 'download', 'status',
                  'owner', 'create_time', 'remark')
