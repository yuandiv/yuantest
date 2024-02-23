# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from rest_framework import serializers, status
from apps.oms.models import Hawkeye, Device


class HawkeyeSerializer(CustomModelSerializer):
    """
    鹰眼监控-序列化器
    """

    device = BaseNameWritableRelatedField()

    class Meta:
        model = Hawkeye
        fields = "__all__"
        read_only_fields = ["id"]
