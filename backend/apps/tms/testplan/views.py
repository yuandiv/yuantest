# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from apps.tms.models import TestPlan
from apps.tms.testplan.serializers import *
from apps.tms.testplan.resources import *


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
    import_resources = TestPlanImportResouces
    export_resources = TestPlanExportResouces
