# -*- coding: utf-8 -*-

from api.system.models import LoginLog
from api.utils.serializers import CustomModelSerializer

class LoginLogSerializer(CustomModelSerializer):
    """
    登录日志权限-序列化器
    """

    class Meta:
        model = LoginLog
        fields = "__all__"
        read_only_fields = ["id"]