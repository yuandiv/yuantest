# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from .models import TestPlan
from .serializers import *
from .resources import *
from .filters import *


class TestPlanViewSet(CustomModelViewSet):
    """
    测试计划-视图
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = TestPlan.objects.all()
    serializer_class = TestPlanSerializer
    list_serializer_class = ListTestPlanSerializer
    filterset_class = TestPlanFilterSet
    import_resources = TestPlanImportResouces
    export_resources = TestPlanExportResouces
