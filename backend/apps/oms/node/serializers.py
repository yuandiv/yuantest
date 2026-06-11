# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from apps.oms.host.models import Host


class NodeSerializer(CustomModelSerializer):
    """
    节点管理-序列化器（兼容层，使用 Host 模型）
    """

    class Meta:
        model = Host
        fields = "__all__"
        read_only_fields = ["id"]
