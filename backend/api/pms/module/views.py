# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.pms.models import Module
from api.pms.module.serializers import *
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
    create_serializer_class = ModuleCreateUpdateSerializer
    update_serializer_class = ModuleCreateUpdateSerializer

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        data = []
        if ('product' in request.query_params):
            queryset = Module.objects.filter(
                product=request.query_params['product'])
            serializer = ModuleTreeSelectSerializer(
                queryset, many=True, request=request)
            data = list2tree(index=None, data=serializer.data)
            if ('protocol' in request.query_params):
                if (request.query_params['protocol']):
                    data = list2tree(
                        index=None, data=serializer.data, deep=True)
        return JsonResponse(data=data, msg="获取成功")
