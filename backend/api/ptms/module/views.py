# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.ptms.models import Module
from api.ptms.module.serializers import *
from api.utils.tree_utils import list2tree

class ModuleViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Module.objects.all()
    serializer_class = ModuleSerializer

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = Module.objects.all()
        serializer = ModuleTreeSelectSerializer(queryset, many=True, request=request)
        data = list2tree(None,serializer.data)
        return JsonResponse(data=data, msg="获取成功")

