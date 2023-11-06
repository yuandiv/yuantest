# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.response import JsonResponse
from core.viewset import CustomModelViewSet
from apps.tms.models import Job
from apps.tms.job.serializers import *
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
        
    @action(methods=['PUT'], detail=False, permission_classes=[])
    def retry(self, request, *args, **kwargs):
        """
        开始重试任务
        """
        try:
            tasks.retry(kwargs.get('pk'),request.data.get('job_execution'),request.data.get('selected_retry'))
            return JsonResponse(msg="重试成功")
        except Exception as ex:
            return JsonResponse(code=500, msg=f"重试失败：{str(ex)}")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def stop(self, request, *args, **kwargs):
        """
        开始执行任务
        """
        try:
            for data in request.data:
                tasks.stop(data)
            return JsonResponse(msg="停止成功")
        except Exception as ex:
            return JsonResponse(code=500, msg=f"停止失败：{str(ex)}" )

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def stop_no_wait(self, request, *args, **kwargs):
        """
        开始执行任务
        """
        try:
            for data in request.data:
                tasks.stop_no_wait(data)
            return JsonResponse(msg="停止成功")
        except Exception as ex:
            return JsonResponse(code=500, msg=f"停止失败：{str(ex)}" )

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def pause(self, request, *args, **kwargs):
        try:
            for data in request.data:
                tasks.pause(data)
            return JsonResponse(msg="暂停成功")
        except Exception as ex:
            return JsonResponse(code=500, msg=f"暂停失败：{str(ex)}" )

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def resume(self, request, *args, **kwargs):
        try:
            for data in request.data:
                tasks.resume(data)
            return JsonResponse(msg="恢复成功")
        except Exception as ex:
            return JsonResponse(code=500, msg=f"恢复失败：{str(ex)}" )
        
