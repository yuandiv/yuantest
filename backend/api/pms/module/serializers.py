# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.pms.models import Module
from api.stms.models import ProtocolType
from api.stms.protocol.serializers import ProtocolTypeTreeSelectSerializer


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
    children = serializers.SerializerMethodField(read_only=True)
    label = serializers.CharField(source='name')

    def get_children(self, instance):
        queryset = ProtocolType.objects.filter(module=instance.id)
        return ProtocolTypeTreeSelectSerializer(queryset, many=True, request=self.request).data

    class Meta:
        model = Module
        fields = ('id', 'label', 'children', 'parent')
        fields = "__all__"
        read_only_fields = ["id"]
