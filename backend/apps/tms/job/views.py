# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from apps.utils.json_response import JsonResponse
from apps.utils.viewset import CustomModelViewSet
from apps.tms.job.scheduler.runner import Runner
from apps.tms.models import Job
from apps.tms.job.serializers import *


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
    create_serializer_class = JobCreateUpdateSerializer
    update_serializer_class = JobCreateUpdateSerializer

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def start(self, request, *args, **kwargs):
        """
        开始执行任务
        """
        try:
            Runner(request.data).strat()
            return JsonResponse(msg="执行成功")
        except Exception as e:
            return JsonResponse(msg="执行失败")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def stop(self, request, *args, **kwargs):
        """
        开始执行任务
        """
        try:
            Runner(request.data).stop()
            return JsonResponse(msg="停止成功")
        except Exception as e:
            return JsonResponse(msg="停止失败")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def stop_no_wait(self, request, *args, **kwargs):
        """
        开始执行任务
        """
        try:
            Runner(request.data).stop_no_wait()
            return JsonResponse(msg="停止成功")
        except Exception as e:
            return JsonResponse(msg="停止失败")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def pause(self, request, *args, **kwargs):
        try:
            Runner(request.data).pause()
            return JsonResponse(msg="暂停成功")
        except Exception as e:
            return JsonResponse(msg="暂停失败")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def resume(self, request, *args, **kwargs):
        try:
            Runner(request.data).resume()
            return JsonResponse(msg="恢复成功")
        except Exception as e:
            return JsonResponse(msg="恢复失败")
