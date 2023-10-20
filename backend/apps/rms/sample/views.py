# -*- coding: utf-8 -*-

from apps.rms.models import *
from apps.rms.sample.serializers import *
from core.viewset import CustomModelViewSet
from django.http import FileResponse
from rest_framework.decorators import action


class SampleDataViewSet(CustomModelViewSet):
    """
    样本管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = SampleData.objects.all()
    serializer_class = SampleDataSerializer
    filter_fields = ['name', ]
    permission_classes = []
    
class SampleFileViewSet(CustomModelViewSet):
    """
    样本管理接口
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