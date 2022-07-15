# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.system.models import Role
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
    create_serializer_class = RoleCreateUpdateSerializer
    update_serializer_class = RoleCreateUpdateSerializer

    @action(methods=['GET'], detail=False, permission_classes=[])
    def getMenus(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的菜单"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleMenuTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def getDepts(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的菜单"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleDeptTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def dataScope(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的菜单"""
        Role.objects.filter(id=request.data['id']).update(**request.data)
        return JsonResponse(data=None, msg="修改ssdsdf")