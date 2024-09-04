# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from .models import Hawkeye
from .serializers import *
from .resources import *
from .filters import *


class HawkeyeViewSet(CustomModelViewSet):
    """
    鹰眼管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = Hawkeye.objects.all()
    serializer_class = HawkeyeSerializer
    filterset_class = HawkeyeFilterSet
    import_resources = HawkeyeResouces
    export_resources = HawkeyeResouces
