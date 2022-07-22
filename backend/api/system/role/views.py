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
    def get_menus(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的菜单"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleMenuTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def get_depts(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的菜单"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleDeptTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

class RoleAuthUserViewSet(CustomModelViewSet):
    """
    角色授权用户管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Role.objects.all()
    serializer_class = RoleAuthUserSerializer

    @action(methods=['GET'], detail=False, permission_classes=[])
    def allocated_list(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的菜单"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleDeptTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def unallocated_list(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的菜单"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleDeptTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def cancel(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的菜单"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleDeptTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def cancel_all(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的菜单"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleDeptTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def select_all(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的菜单"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleDeptTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)