# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.tms.models import JobLog
from apps.tms.joblog.serializers import *
from apps.tms.job.utils.core_result import *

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

    @action(methods=['GET'], detail=False, permission_classes=[])
    def record(self, request, *args, **kwargs):
        queryset = JobLog.objects.filter(
            testcase=request.query_params.get('testcase')).exclude(status='0').order_by('-run_time')
        page = self.paginate_queryset(queryset)
        serializer = self.get_serializer(page, many=True, request=request)
        return self.get_paginated_response(serializer.data)

    @action(methods=['GET'], detail=True, url_path='result')
    def result(self, request, *args, **kwargs):
        try:
            data = {'testcase':[],'success':[],'failed':[],'block':[]}
            testcases = JobLog.objects.filter(job_execution=kwargs.get('pk'))
            for testcase in testcases:
                count_step_block = 0
                count_step_failed = 0
                count_step_success = 0
                for step in testcase.steps:
                    result = step.get('result')
                    count_step_block = count_step_block + 1 if(result==Result.BLOCK) else count_step_block
                    count_step_failed = count_step_failed + 1 if(result==Result.FAILED) else count_step_failed
                    count_step_success = count_step_success + 1 if(result==Result.SUCCESS) else count_step_success
                data['testcase'].append(testcase.number)
                data['block'].append(count_step_block)
                data['failed'].append(count_step_failed)
                data['success'].append(count_step_success)
            return JsonResponse(data=data, msg="获取统计信息成功")
        except Exception as e:
            return JsonResponse(code=500, msg=f"获取统计信息失败：{str(e)}" )