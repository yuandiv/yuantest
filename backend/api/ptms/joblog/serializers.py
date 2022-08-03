# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.ptms.models import JobLog

class JobLogSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """
    class Meta:
        model = JobLog
        fields = "__all__"
        read_only_fields = ["id"]
    