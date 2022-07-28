# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.system.models import Notice

class NoticeSerializer(CustomModelSerializer):
    """
    字典-序列化器
    """
    class Meta:
        model = Notice
        fields = "__all__"
        read_only_fields = ["id"]
