# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.tms.models import Bug
from api.utils.field_util import BaseNameField


class BugListSerializer(CustomModelSerializer):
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
