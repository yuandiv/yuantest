# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from .models import *
from .serializers import *
from .filters import *


class WhiteListViewSet(CustomModelViewSet):
    """
    接口白名单
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = WhiteList.objects.all()
    serializer_class = WhiteListSerializer
    filterset_class = WhiteListFilterSet
