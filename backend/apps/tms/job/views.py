# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.response import JsonResponse
from core.viewset import CustomModelViewSet
from apps.tms.models import Job
from apps.tms.job.serializers import *
from apps.tms.job.filters import *
from apps.tms import tasks


class JobViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Job.objects.all()
    serializer_class = JobSerializer
    filter_class = JobFilter
    list_serializer_class = JobListSerializer

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def start(self, request, *args, **kwargs):
        """
        开始执行任务
        """
        try:
            for data in request.data:
                tasks.start(data)
            return JsonResponse(msg="执行成功")
        except Exception as ex:
            return JsonResponse(code=500, msg=f"执行失败：{str(ex)}")

    @action(methods=['PUT'], detail=True, permission_classes=[])
    def retry(self, request, *args, **kwargs):
        """
        开始重试任务
        """
        try:
            tasks.retry(kwargs.get('pk'), request.data.get(
                'job_execution'), request.data.get('testcases'), request.data.get('sync_case'), request.data.get('executor'))
            return JsonResponse(msg="重试成功")
        except Exception as ex:
            return JsonResponse(code=500, msg=f"重试失败：{str(ex)}")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def stop(self, request, *args, **kwargs):
        """
        停止执行任务
        """
        try:
            for data in request.data:
                tasks.stop(data)
            return JsonResponse(msg="停止成功")
        except Exception as ex:
            return JsonResponse(code=500, msg=f"停止失败：{str(ex)}")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def stop_no_wait(self, request, *args, **kwargs):
        """
        停止执行任务
        """
        try:
            for data in request.data:
                tasks.stop_no_wait(data)
            return JsonResponse(msg="停止成功")
        except Exception as ex:
            return JsonResponse(code=500, msg=f"停止失败：{str(ex)}")
