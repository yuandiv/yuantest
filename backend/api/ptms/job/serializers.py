# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.ptms.models import Job

class JobSerializer(CustomModelSerializer):
    """
    在线用户-序列化器
    """
    class Meta:
        model = Job
        fields = "__all__"
        read_only_fields = ["id"]
