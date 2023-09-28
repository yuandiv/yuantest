# -*- coding: utf-8 -*-

from apps.rms.models import Sample
from apps.rms.sample.serializers import SampleSerializer
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from rest_framework.decorators import action


class SampleViewSet(CustomModelViewSet):
    """
    样本管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Sample.objects.all()
    serializer_class = SampleSerializer
    filter_fields = ['name', ]
    permission_classes = []

    @action(methods=['GET','POST'],detail=False,permission_classes=[])
    def files(self, request, *args, **kwargs):
        queryset = Sample.objects.all()
        serializer = SampleSerializer(queryset,many=True,request=request)
        return JsonResponse(data=serializer.data,msg="获取成功")