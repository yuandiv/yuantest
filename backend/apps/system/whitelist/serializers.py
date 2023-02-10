# -*- coding: utf-8 -*-

from apps.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from apps.system.models import WhiteList


class WhiteListSerializer(CustomModelSerializer):
    """
    接口白名单-序列化器
    """

    class Meta:
        model = WhiteList
        fields = "__all__"
        read_only_fields = ["id"]
