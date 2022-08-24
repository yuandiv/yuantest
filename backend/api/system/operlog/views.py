# -*- coding: utf-8 -*-

from api.system.models import OperLog
from api.system.operlog.serializers import OperLogSerializer
from api.utils.viewset import CustomModelViewSet

class OperLogViewSet(CustomModelViewSet):
    """
    登录日志接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = OperLog.objects.all()
    serializer_class = OperLogSerializer
    extra_filter_backends = []