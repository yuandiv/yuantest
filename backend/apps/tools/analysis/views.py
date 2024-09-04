# -*- coding: utf-8 -*-

from django.http import FileResponse
from rest_framework.decorators import action
from core.response import JsonResponse
from core.viewset import CustomModelViewSet
from apps.tools.models import *
from apps.tools.analysis.serializers import *
from apps.tools.analysis.filters import *
from apps.tools import tasks


class AnalysisJobViewSet(CustomModelViewSet):
    """
    数据分析任务接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = AnalysisJob.objects.all()
    serializer_class = AnalysisJobSerializer
    filterset_class = AnalysisJobFilterSet

    @action(methods=["PUT"], detail=False, permission_classes=[])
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

    @action(methods=["PUT"], detail=False, permission_classes=[])
    def stop(self, request, *args, **kwargs):
        """
        开始执行任务
        """
        try:
            for data in request.data:
                tasks.stop(data)
            return JsonResponse(msg="停止成功")
        except Exception as ex:
            return JsonResponse(code=500, msg=f"停止失败：{str(ex)}")


class AnalysisFileViewSet(CustomModelViewSet):
    """
    数据分析文件接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = AnalysisFile.objects.all()
    serializer_class = AnalysisFileSerializer
    filterset_class = AnalysisFileFilterSet

    @action(methods=["POST"], detail=False, permission_classes=[])
    def download(self, request, pk=None, *args, **kwargs):
        file_name = request.data.get("url")
        response = FileResponse(open(file_name, "rb"))
        return response


class AnalysisInfoViewSet(CustomModelViewSet):
    """
    数据分析详情接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = AnalysisInfo.objects.all()
    serializer_class = AnalysisInfoSerializer
    filterset_class = AnalysisInfoFilterSet
