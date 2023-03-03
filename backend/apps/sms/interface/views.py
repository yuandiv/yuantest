# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from utils.formatter import list2tree
from apps.sms.models import Interface
from rest_framework.decorators import action
from apps.sms.interface.serializers import *
from apps.sms.interface.resources import *


class InterfaceViewSet(CustomModelViewSet):
    """
    接口管理视图
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Interface.objects.all()
    serializer_class = InterfaceSerializer
    import_export_resources = InterfaceResouces

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = self.filter_queryset(self.get_queryset())
        serializer = InterfaceSerializer(
            queryset, many=True, request=request)
        data = list2tree(serializer.data)
        return JsonResponse(data=data, msg="获取成功")
