# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.stms.models import PFJob


class JobSerializer(CustomModelSerializer):
    """任务序列化器"""
    class Meta:
        model = PFJob
        fields = "__all__"
        read_only_fields = ["id"]
