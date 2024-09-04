# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from apps.sys.models import OperLog
from apps.sys.operlog.serializers import *
from apps.sys.operlog.filters import *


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
    filterset_class = OperLogFilterSet
