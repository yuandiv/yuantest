# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from .models import Host


class HostSerializer(CustomModelSerializer):
    """
    主机管理-序列化器
    """

    class Meta:
        model = Host
        fields = "__all__"
        read_only_fields = ["id"]

    def to_representation(self, instance):
        """返回时对密码字段脱敏"""
        ret = super().to_representation(instance)
        if ret.get("password"):
            ret["password"] = "******"
        if ret.get("pkey_passwd"):
            ret["pkey_passwd"] = "******"
        return ret
