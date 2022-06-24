# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.system.dict.models import *
from api.system.dict.serializers import *

class DictTypeViewSet(CustomModelViewSet):
    """
    字典管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = DictType.objects.all()
    serializer_class = DictTypeSerializer
    update_serializer_class = DictTypeSerializer

class DictDataViewSet(CustomModelViewSet):
    """
    字典管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = DictData.objects.all()
    serializer_class = DictDataSerializer

    @action(methods=['GET'], detail=True, permission_classes=[])
    def get_type_data(self, request, type):
        """
        通过DictType dictType获取对应的字典数据
        """
        # id = DictType.objects.filter(type=type).first().id
        queryset = self.queryset.filter(type=type)
        serializer = DictDataSerializer(queryset, many=True, request=request)
        data = serializer.data
        # return self.get_paginated_response(serializer.data)
        return JsonResponse(data=data, msg="获取成功")