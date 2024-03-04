# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.tms.models import TestCase
from apps.tms.testcase.serializers import *
from apps.tms.testcase.resources import *
from apps.tms.testcase.filters import *


class TestCaseViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = TestCase.objects.all()
    serializer_class = TestCaseSerializer
    filter_class = TestCaseFilter
    import_resources = TestCaseImportResouces
    export_resources = TestCaseExportResouces
