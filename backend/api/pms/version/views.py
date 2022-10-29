# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.pms.models import Version
from api.utils.tree_utils import list2tree
from api.pms.version.serializers import *


class VersionViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Version.objects.all()
    serializer_class = VersionSerializer
    create_serializer_class = VersionCerateUpdateSerializer
    update_serializer_class = VersionCerateUpdateSerializer

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        data = []
        if ('product' in request.query_params):
            queryset = Version.objects.filter(
                product=request.query_params['product'])
            serializer = VersionTreeSelectSerializer(
                queryset, many=True, request=request)
            data = list2tree(None, serializer.data)
        return JsonResponse(data=data, msg="获取成功")
