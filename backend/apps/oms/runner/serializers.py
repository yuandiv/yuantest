# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from .models import Runner


class RunnerSerializer(CustomModelSerializer):
    """
    执行机管理-序列化器
    """

    class Meta:
        model = Runner
        fields = "__all__"
        read_only_fields = ["id"]
