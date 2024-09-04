# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from .models import TestDesign
from .serializers import *
from .filters import *


class TestDesignViewSet(CustomModelViewSet):
    """
    测试设计-视图
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = TestDesign.objects.all()
    serializer_class = TestDesignSerializer
    list_serializer_class = ListTestDesignSerializer
    filterset_class = TestDesignFilterSet
