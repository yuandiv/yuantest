# -*- coding: utf-8 -*-

from rest_framework import serializers, status
from apps.tms.models import Bug
from core.serializers import CustomModelSerializer
from core.relations import (
    BaseNameWritableRelatedField, UserNameWritableRelatedField)


class BugSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    product = BaseNameWritableRelatedField()
    version = BaseNameWritableRelatedField()
    module = BaseNameWritableRelatedField()
    towner = UserNameWritableRelatedField()
    downer = UserNameWritableRelatedField()
    tcs = BaseNameWritableRelatedField(many=True)

    class Meta:
        model = Bug
        fields = "__all__"
        read_only_fields = ["id"]
