# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from .models import Host
from .serializers import *
from .resources import *
from .filters import *


class HostViewSet(CustomModelViewSet):
    """
    主机管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = Host.objects.all()
    serializer_class = HostSerializer
    filterset_class = HostFilterSet
    import_resources = HostResouces
    export_resources = HostResouces
