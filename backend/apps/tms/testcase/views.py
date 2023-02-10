# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse
from apps.tms.models import TestCase
from apps.tms.testcase.serializers import *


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
    create_serializer_class = TestCaseCreateUpdateSerializer
    update_serializer_class = TestCaseCreateUpdateSerializer
    import_serializer_class = TestCaseImportSerializer
    export_serializer_class = TestCaseExportSerializer
    import_field_dict = TestCaseImportSerializer.import_field_dict
    export_field_label = TestCaseExportSerializer.export_field_label
