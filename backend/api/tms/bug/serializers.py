# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.tms.models import Bug


class MyCharField(serializers.CharField):
    def to_representation(self, value):
        return {'id': value.id, "name": value.name}


class BugSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    product_name = serializers.CharField(source="product.name", read_only=True)
    version_name = serializers.CharField(source="version.name", read_only=True)
    module_name = serializers.CharField(source="module.name", read_only=True)
    cowner_name = serializers.CharField(
        source="cowner.username", read_only=True)
    downer_name = serializers.CharField(
        source="downer.username", read_only=True)
    requirement_name = serializers.CharField(
        source="requirement.name", read_only=True)
    impactVer_name = serializers.CharField(
        source="impactVer.name", read_only=True)
    expClosedVer_name = serializers.CharField(
        source="expClosedVer.name", read_only=True)
    closedVer_name = serializers.CharField(
        source="closedVer.name", read_only=True)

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
