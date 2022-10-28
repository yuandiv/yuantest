# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.stms.models import PFTestLog
from api.stms.testlog.serializers import *


class TestLogViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = PFTestLog.objects.all()
    serializer_class = TestLogSerializer
    export_field_label = ['用例编号', '协议名称', '字段名称', 'SDX别名', 'Pcap路径', '规则文件路径', '期望值', '实际值',
                          '执行结果', '初始化时间', '开始时间', '结束时间', '备注']
    export_serializer_class = TestLogExportSerializer
