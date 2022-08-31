# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.ptms.models import TestCase
from api.ptms.testcase.serializers import *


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
    export_field_label = ['用例编号', '用例名称', '预置条件', '组网环境', '用例级别', '操作步骤', '期望结果', '是否可自动化', '自动化参数',
                          '用例描述', '备注']
    export_serializer_class = TestCaseExportSerializer
    import_serializer_class = TestCaseImportSerializer
    import_field_dict = {'number': '用例编号', 'name': '用例名称', 'precondition': '预置条件', 'net': '组网环境', 'level': '用例级别',
                         'steps': '操作步骤', 'expect': '期望结果', 'automation': '是否可自动化', 'autoparams': '自动化参数', 'desc': '用例描述', 'remark': '备注'}
