# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.ptms.models import Protocol

class ProtocolSerializer(CustomModelSerializer):
    """
    网络协议-序列化器
    """
    class Meta:
        model = Protocol
        fields = "__all__"
        read_only_fields = ["id"]
    