# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.pms.models import Version
from api.pms.module.serializers import ModuleSerializer

class VersionSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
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
    执行日志-序列化器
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
    children = serializers.SerializerMethodField(read_only=True)
    
    def get_children(self,instance):
        return instance

    class Meta:
        model = Version
        fields = "__all__"
        read_only_fields = ["id"]