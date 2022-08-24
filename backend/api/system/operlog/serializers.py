# -*- coding: utf-8 -*-

from api.system.models import OperLog
from api.utils.serializers import CustomModelSerializer

class OperLogSerializer(CustomModelSerializer):
    """
    登录日志权限-序列化器
    """

    class Meta:
        model = OperLog
        fields = "__all__"
        read_only_fields = ["id"]