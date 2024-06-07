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
