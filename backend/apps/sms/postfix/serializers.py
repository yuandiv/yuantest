# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.sms.models import Postfix
from rest_framework import serializers


class PostfixSerializer(CustomModelSerializer):
    """
    解析用例-序列化器
    """
    product = BaseNameWritableRelatedField()
    packet = BaseNameWritableRelatedField()
    field = BaseNameWritableRelatedField()

    class Meta:
        model = Postfix
        fields = "__all__"
        read_only_fields = ["id"]
