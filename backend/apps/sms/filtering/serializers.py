# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.sms.models import Filtering
from rest_framework import serializers


class FilteringSerializer(CustomModelSerializer):
    """
    解析用例-序列化器
    """
    product = BaseNameWritableRelatedField()

    class Meta:
        model = Filtering
        fields = "__all__"
        read_only_fields = ["id"]
