# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from .models import Env
from .serializers import *
from .resources import *
from .filters import *


class EnvViewSet(CustomModelViewSet):
    """
    环境管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Env.objects.all()
    serializer_class = EnvSerializer
    filter_class = EnvFilter
    import_resources = EnvResouces
    export_resources = EnvResouces
