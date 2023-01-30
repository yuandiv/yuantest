# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.tms.models import Requirement
from api.utils.field_util import UserNameField


class RequirementSerializer(CustomModelSerializer):
    """
    产品需求-查询序列化器
    """
    product_name = serializers.CharField(source="product.name", read_only=True)
    version_name = serializers.CharField(source="version.name", read_only=True)
    module_name = serializers.CharField(source="module.name", read_only=True)
    parent_name = serializers.CharField(source="parent.name", read_only=True)
    owner_name = serializers.SerializerMethodField(read_only=True)
    reviewer = UserNameField(many=True, read_only=True)

    def get_owner_name(self, instance):
        return instance.owner.name + "(" + instance.owner.username + ")"

    class Meta:
        model = Requirement
        fields = "__all__"
        read_only_fields = ["id"]


class RequirementCreateUpdateSerializer(CustomModelSerializer):
    """
    产品需求-新增修改序列化器
    """
    class Meta:
        model = Requirement
        fields = "__all__"
        read_only_fields = ["id"]
