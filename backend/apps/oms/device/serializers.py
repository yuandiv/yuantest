# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.oms.models import Device


class DeviceSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """

    env = BaseNameWritableRelatedField()

    class Meta:
        model = Device
        fields = "__all__"
        read_only_fields = ["id"]
