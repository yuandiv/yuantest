# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from apps.tms.models import JobExecution, JobLog
from apps.tms.jobexecution.serializers import *
from rest_framework.decorators import action
from core.response import JsonResponse
from apps.tms.job.utils.core_result import *


class JobExecutionViewSet(CustomModelViewSet):
    """
    任务执行记录管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = JobExecution.objects.all()
    serializer_class = JobExecutionSerializer

    @action(methods=['GET'], detail=True, url_path='passrate')
    def passrate(self, request, *args, **kwargs):
        """获取执行通过率"""
        try:
            data = {'passrate':0}
            testcases = JobLog.objects.filter(job_execution=kwargs.get('pk'))
            passcases = testcases.filter(status='3')
            data['passrate'] = passcases/testcases
            return JsonResponse(data=data, msg="")
        except Exception as e:
            return JsonResponse(code=500, msg=f"获取通过率失败：{str(e)}" )
        
    @action(methods=['GET'], detail=True, url_path='statistic')
    def statistic(self, request, *args, **kwargs):
        try:
            data = {'testcase':[],'pass':[],'fail':[],'block':[]}
            testcases = JobLog.objects.filter(job_execution=kwargs.get('pk'))
            for testcase in testcases:
                count_step_block = 0
                count_step_fail = 0
                count_step_pass = 0
                for step in testcase.steps:
                    result = step.get('result')
                    count_step_block = count_step_block + 1 if(result==Result.BLOCK.value) else count_step_block
                    count_step_fail = count_step_fail + 1 if(result==Result.FAIL.value) else count_step_fail
                    count_step_pass = count_step_pass + 1 if(result==Result.PASS.value) else count_step_pass
                data['testcase'].append(testcase.number)
                data['block'].append(count_step_block)
                data['fail'].append(count_step_fail)
                data['pass'].append(count_step_pass)
            return JsonResponse(data=data, msg="获取统计信息成功")
        except Exception as e:
            return JsonResponse(code=500, msg=f"获取统计信息失败：{str(e)}" )