# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.pms.models import Requirement

class RequirementSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    product_name = serializers.CharField(source="product.name", read_only=True)
    module_name = serializers.CharField(source="module.name", read_only=True)
    class Meta:
        model = Requirement
        fields = "__all__"
        read_only_fields = ["id"]
    
class RequirementCreateSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    class Meta:
        model = Requirement
        fields = "__all__"
        read_only_fields = ["id"]

class RequirementUpdateSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    class Meta:
        model = Requirement
        fields = "__all__"
        read_only_fields = ["id"]