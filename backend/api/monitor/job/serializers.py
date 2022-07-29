# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.monitor.models import Online

class OnlineSerializer(CustomModelSerializer):
    """
    在线用户-序列化器
    """
    class Meta:
        model = Online
        fields = "__all__"
        read_only_fields = ["id"]
