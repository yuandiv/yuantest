# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from .models import Runner
from .serializers import *
from .resources import *
from .filters import *


class RunnerViewSet(CustomModelViewSet):
    """
    执行机管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Runner.objects.all()
    serializer_class = RunnerSerializer
    filter_class = RunnerFilter
    import_resources = RunnerResouces
    export_resources = RunnerResouces
