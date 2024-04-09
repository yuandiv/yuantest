# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from .models import Env


class EnvSerializer(CustomModelSerializer):
    """
    环境管理-序列化器
    """

    class Meta:
        model = Env
        fields = "__all__"
        read_only_fields = ["id"]
