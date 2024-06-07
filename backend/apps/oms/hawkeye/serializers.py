# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from rest_framework import serializers
from apps.oms.models import Hawkeye


class HawkeyeSerializer(CustomModelSerializer):
    """
    鹰眼监控-序列化器
    """

    host = serializers.SlugRelatedField(
        many=False,
        read_only=True,
        slug_field='address'
    )

    class Meta:
        model = Hawkeye
        fields = "__all__"
        read_only_fields = ["id"]
