# -*- coding: utf-8 -*-

from apps.utils.viewset import CustomModelViewSet
from apps.tms.models import JobLog
from apps.tms.joblog.serializers import *
from rest_framework.decorators import action
from apps.utils.json_response import JsonResponse


class JobLogViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = JobLog.objects.all()
    serializer_class = JobLogSerializer
    list_serializer_class = JobLogListSerializer
    create_serializer_class = JobLogCreateUpdateSerializer
    update_serializer_class = JobLogCreateUpdateSerializer
    export_field_label = ['任务名称', '用例编号', '用例名称',
                          '执行结果', '初始化时间', '开始时间', '结束时间', '备注']
    export_serializer_class = JobLogExportSerializer

    @action(methods=['GET'], detail=False, permission_classes=[])
    def record(self, request, *args, **kwargs):
        queryset = JobLog.objects.filter(
            testcase=request.query_params.get('testcase')).exclude(status='0')
        serializer = JobLogSerializer(
            queryset, many=True, request=request)
        return JsonResponse(data=serializer.data, msg="执行成功")
