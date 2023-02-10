# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse
from apps.system.models import Dept
from apps.system.dept.serializers import *
from apps.utils.tree_utils import list2tree


class DeptViewSet(CustomModelViewSet):
    """
    部门管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Dept.objects.all()
    serializer_class = DeptSerializer
    create_serializer_class = DeptCreateUpdateSerializer
    update_serializer_class = DeptCreateUpdateSerializer
    # extra_filter_backends = []

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = Dept.objects.all()
        serializer = DeptTreeSelectSerializer(
            queryset, many=True, request=request)
        data = list2tree(serializer.data)
        return JsonResponse(data=data, msg="获取成功")

    @action(methods=['GET'], detail=False, permission_classes=[])
    def exclude(self, request, *args, **kwargs):
        queryset = Dept.objects.filter().exclude(id=kwargs.get('pk')).all()
        serializer = DeptSerializer(queryset, many=True, request=request)
        data = serializer.data
        return JsonResponse(data=data, msg="获取成功")
