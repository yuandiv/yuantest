# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.pms.models import Requirement

class RequirementSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    product_name = serializers.SlugRelatedField(slug_field="name", source="product", read_only=True)
    module_name = serializers.SlugRelatedField(slug_field="name", source="module", read_only=True)
    class Meta:
        model = Requirement
        fields = "__all__"
        read_only_fields = ["id"]
    
class RequirementCreateUpdateSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    class Meta:
        model = Requirement
        fields = "__all__"
        read_only_fields = ["id"]