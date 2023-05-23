# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.pts.models import Linking
from rest_framework import serializers


class LinkingSerializer(CustomModelSerializer):
    """
    通联用例-序列化器
    """
    product = BaseNameWritableRelatedField()
    protocol = BaseNameWritableRelatedField()
    field = BaseNameWritableRelatedField()

    class Meta:
        model = Linking
        fields = "__all__"
        read_only_fields = ["id"]


class LinkingTreeSelectSerializer(CustomModelSerializer):
    """
    通联用例-树型菜单表的序列化器
    """
    type = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return instance._meta.object_name

    class Meta:
        model = Linking
        fields = ('id', 'name', 'type')
        read_only_fields = ["id"]
