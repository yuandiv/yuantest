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

    @action(methods=['GET'], detail=True, url_path='result')
    def result(self, request, *args, **kwargs):
        try:
            data = {'number': [], 'pass': [],
                    'fail': [], 'block': [], 'norun': []}

            testcases = JobLog.objects.filter(job_execution=kwargs.get('pk'))
            for testcase in testcases:
                count_step_block = 0
                count_step_fail = 0
                count_step_pass = 0
                count_step_norun = 0
                for step in testcase.steps:
                    result = step.get('result')
                    count_step_block = count_step_block + \
                        1 if (result == Result.BLOCK.value) else count_step_block
                    count_step_fail = count_step_fail + \
                        1 if (result == Result.FAIL.value) else count_step_fail
                    count_step_pass = count_step_pass + \
                        1 if (result == Result.PASS.value) else count_step_pass
                    count_step_norun = count_step_norun if (
                        result) else count_step_norun + 1
                data['number'].append(testcase.number)
                data['block'].append(count_step_block)
                data['fail'].append(count_step_fail)
                data['pass'].append(count_step_pass)
                data['norun'].append(count_step_norun)

            cases = {}
            cases['norun'] = JobLog.objects.filter(
                job_execution=kwargs.get('pk')).filter(status='0').count()
            cases['running'] = JobLog.objects.filter(
                job_execution=kwargs.get('pk')).filter(status='2').count()
            cases['pass'] = JobLog.objects.filter(
                job_execution=kwargs.get('pk')).filter(status='3').count()
            cases['fail'] = JobLog.objects.filter(
                job_execution=kwargs.get('pk')).filter(status='4').count()
            cases['block'] = JobLog.objects.filter(
                job_execution=kwargs.get('pk')).filter(status='5').count()
            cases_total = cases['norun'] + \
                cases['pass'] + cases['fail'] + cases['block']
            cases_passrate = 100 if (cases_total == 0) else '%.2f' % (
                cases['pass'] / cases_total * 100)
            cases['summary'] = f'共计：{cases_total} 个用例，执行通过率：{cases_passrate} %'
            data['cases'] = cases

            steps = {}
            steps['norun'] = sum(data['norun'])
            steps['pass'] = sum(data['pass'])
            steps['fail'] = sum(data['fail'])
            steps['block'] = sum(data['block'])
            steps_total = sum([steps['norun'], steps['pass'],
                              steps['fail'], steps['block']])
            steps_passrate = 100 if (steps_total == 0) else '%.2f' % (
                steps['pass'] / steps_total * 100)
            steps['summary'] = f'共计：{steps_total} 个步骤，执行通过率：{steps_passrate} %'
            data['steps'] = steps

            analysis = {}
            analysis['todo'] = JobLog.objects.filter(
                job_execution=kwargs.get('pk')).filter(analysis='0').count()
            analysis['env'] = JobLog.objects.filter(
                job_execution=kwargs.get('pk')).filter(analysis='1').count()
            analysis['case'] = JobLog.objects.filter(
                job_execution=kwargs.get('pk')).filter(analysis='2').count()
            analysis['script'] = JobLog.objects.filter(
                job_execution=kwargs.get('pk')).filter(analysis='3').count()
            analysis['bug'] = JobLog.objects.filter(
                job_execution=kwargs.get('pk')).filter(analysis='4').count()
            analysis_total = sum([analysis['todo'], analysis['env'],
                                 analysis['case'], analysis['script'], analysis['bug']])
            analysis_rate = 100 if (analysis_total == 0) else '%.2f' % (
                (analysis_total - analysis['todo']) / analysis_total * 100)
            analysis['summary'] = f'共计：{analysis_total} 个异常，分析完成率：{analysis_rate} %'
            data['analysis'] = analysis

            return JsonResponse(data=data, msg="获取统计信息成功")
        except Exception as e:
            return JsonResponse(code=500, msg=f"获取统计信息失败：{str(e)}")
