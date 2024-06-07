# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from .models import Executor
from .serializers import *
from .resources import *
from .filters import *


class ExecutorViewSet(CustomModelViewSet):
    """
    执行机管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Executor.objects.all()
    serializer_class = ExecutorSerializer
    filter_class = ExecutorFilter
    import_resources = ExecutorResouces
    export_resources = ExecutorResouces
