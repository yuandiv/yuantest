# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.pts.models import Postfix
from rest_framework import serializers


class PostfixSerializer(CustomModelSerializer):
    """
    后置用例-序列化器
    """
    product = BaseNameWritableRelatedField()
    packet = BaseNameWritableRelatedField()
    field = BaseNameWritableRelatedField()

    class Meta:
        model = Postfix
        fields = "__all__"
        read_only_fields = ["id"]


class PostfixTreeSelectSerializer(CustomModelSerializer):
    """
    后置用例-树型菜单表的序列化器
    """
    type = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return instance._meta.object_name

    class Meta:
        model = Postfix
        fields = ('id', 'name', 'type')
        read_only_fields = ["id"]
