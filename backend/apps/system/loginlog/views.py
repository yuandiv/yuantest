# -*- coding: utf-8 -*-

from apps.system.models import LoginLog
from apps.system.loginlog.serializers import LoginLogSerializer
from apps.utils.viewset import CustomModelViewSet


class LoginLogViewSet(CustomModelViewSet):
    """
    登录日志接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = LoginLog.objects.all()
    serializer_class = LoginLogSerializer
    extra_filter_backends = []
