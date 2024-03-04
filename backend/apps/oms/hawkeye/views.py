# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.oms.models import Hawkeye
from apps.oms.hawkeye.serializers import *
from apps.oms.hawkeye.resources import *
from apps.oms.hawkeye.filters import *


class HawkeyeViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Hawkeye.objects.all()
    serializer_class = HawkeyeSerializer
    filterset_class = HawkeyeFilter
    import_resources = HawkeyeResouces
    export_resources = HawkeyeResouces
