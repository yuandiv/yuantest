# -*- coding: utf-8 -*-

from django.http import FileResponse
from rest_framework.decorators import action
from core.response import JsonResponse
from core.viewset import CustomModelViewSet
from apps.rms.models import *
from apps.rms.sample.serializers import *
from apps.rms import tasks

class SampleJobViewSet(CustomModelViewSet):
    """
    样本分析接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = SampleJob.objects.all()
    serializer_class = SampleJobSerializer
    filter_fields = ['name', ]
    permission_classes = []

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
    
class SampleFileViewSet(CustomModelViewSet):
    """
    样本分析接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = SampleFile.objects.all()
    serializer_class = SampleFileSerializer
    filter_fields = ['name', ]
    permission_classes = []

    @action(methods=['POST'], detail=False, permission_classes=[])
    def download(self, request, pk=None, *args, **kwargs):
        file_name = request.data.get('url')
        response = FileResponse(open(file_name, 'rb'))
        return response