# -*- coding: utf-8 -*-

from api.utils.viewset import CustomModelViewSet
from api.tms.models import TestLog
from api.tms.testlog.serializers import *


class TestLogViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = TestLog.objects.all()
    serializer_class = TestLogSerializer
    export_field_label = ['任务名称', '用例编号', '用例名称', '期望值',
                          '实际值', '执行结果', '初始化时间', '开始时间', '结束时间', '备注']
    export_serializer_class = TestLogExportSerializer
