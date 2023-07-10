# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from apps.tms.models import JobExecution
from apps.tms.jobexecution.serializers import *
from rest_framework.decorators import action
from core.response import JsonResponse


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

    @action(methods=['GET'], detail=True, url_path='results')
    def results(self, request, *args, **kwargs):
        try:
            results = []
            testcases = JobExecution.objects.filter(id=kwargs.get('pk')).first()
            for testcase in testcases:
                print(testcase)
            return JsonResponse(msg="获取统计信息成功")
        except Exception as e:
            return JsonResponse(code=500, msg=f"获取统计信息失败：{str(e)}" )
