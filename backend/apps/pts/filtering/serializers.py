# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.pts.models import Filtering
from rest_framework import serializers


class FilteringSerializer(CustomModelSerializer):
    """
    筛选用例-序列化器
    """
    product = BaseNameWritableRelatedField()

    class Meta:
        model = Filtering
        fields = "__all__"
        read_only_fields = ["id"]


class FilteringTreeSelectSerializer(CustomModelSerializer):
    """
    筛选用例-树型菜单表的序列化器
    """
    type = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return instance._meta.object_name

    class Meta:
        model = Filtering
        fields = ('id', 'name', 'type')
        read_only_fields = ["id"]
