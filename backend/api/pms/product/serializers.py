# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.pms.models import Product

class ProductSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    owner_name = serializers.CharField(source="owner.username", read_only=True)
    class Meta:
        model = Product
        fields = "__all__"
        read_only_fields = ["id"]

class ProductCreateUpdateSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """

    class Meta:
        model = Product
        fields = "__all__"
        read_only_fields = ["id"]

    