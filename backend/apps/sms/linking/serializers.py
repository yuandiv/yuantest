# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.sms.models import Linking
from rest_framework import serializers


class LinkingSerializer(CustomModelSerializer):
    """
    解析用例-序列化器
    """
    product = BaseNameWritableRelatedField()
    protocol = BaseNameWritableRelatedField()
    field = BaseNameWritableRelatedField()

    class Meta:
        model = Linking
        fields = "__all__"
        read_only_fields = ["id"]
