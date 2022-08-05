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
    export_field_label = ['用例编号', '协议名称', '字段名称', 'Pcap路径', 'Rule路径',
                          '期望值', '备注']
    export_serializer_class = TestCaseExportSerializer
    import_serializer_class = TestCaseImportSerializer
    import_field_dict = {'number': '用例编号', 'protocolName': '协议名称', 'fieldName': '字段名称', 'pcap': 'Pcap路径', 'rule': 'Rule路径',
                         'expect': '期望值', 'remark': '备注'}
