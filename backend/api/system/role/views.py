# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.system.role.models import *
from api.system.role.serializers import *

class RoleViewSet(CustomModelViewSet):
    """
    角色管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Role.objects.all()
    serializer_class = RoleSerializer
    # create_serializer_class = RoleCreateUpdateSerializer
    # update_serializer_class = RoleCreateUpdateSerializer

    # @action(methods=['GET'], detail=True, permission_classes=[])
    # def roleId_get_menu(self, request, *args, **kwargs):
    #     """通过角色id获取该角色用于的菜单"""
    #     # instance = self.get_object()
    #     # queryset = instance.menu.all()
    #     queryset = Menu.objects.filter(status=1).all()
    #     serializer = MenuPermissonSerializer(queryset, many=True)
    #     return JsonResponse(data=serializer.data)