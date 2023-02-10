# -*- coding: utf-8 -*-

from apps.utils.viewset import CustomModelViewSet
from apps.tms.models import JobExecution
from apps.tms.jobexecution.serializers import *
from rest_framework.decorators import action
from apps.utils.json_response import JsonResponse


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
