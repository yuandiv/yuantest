# -*- coding: utf-8 -*-

from apps.system.models import OperLog
from apps.system.operlog.serializers import OperLogSerializer
from apps.utils.viewset import CustomModelViewSet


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
