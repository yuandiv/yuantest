# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse
from apps.system.models import Menu
from apps.system.menu.serializers import *
from rest_framework.response import Response
from apps.utils.tree_utils import list2tree


class MenuViewSet(CustomModelViewSet):
    """
    菜单管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Menu.objects.all()
    serializer_class = MenuSerializer
    create_serializer_class = MenuCreateSerializer
    update_serializer_class = MenuCreateSerializer
    search_fields = ['name', 'status']
    filter_fields = ['parent', 'name', 'status', 'visible', 'cache']
    extra_filter_backends = []

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = Menu.objects.all()
        serializer = MenuTreeSelectSerializer(
            queryset, many=True, request=request)
        data = list2tree(serializer.data)
        return JsonResponse(data=data, msg="获取成功")
