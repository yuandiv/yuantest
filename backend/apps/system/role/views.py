# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse
from apps.system.models import Role, Users
from apps.system.role.serializers import *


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

    @action(methods=['GET'], detail=True, permission_classes=[])
    def get_menus(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的菜单"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleMenuTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=True, permission_classes=[])
    def get_depts(self, request, *args, **kwargs):
        """通过角色id获取该角色用于的部门"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleDeptTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)


class AuthRoleViewSet(CustomModelViewSet):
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

    @action(methods=['GET'], detail=False, permission_classes=[])
    def allocated(self, request, *args, **kwargs):
        """通过用户id获取授权角色列表"""
        queryset = Role.objects.filter(
            users__id__contains=request.query_params['userId'])
        serializer = RoleSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def unallocated(self, request, *args, **kwargs):
        """通过用户id获取未授权角色列表"""
        queryset = Role.objects.exclude(
            users__id__contains=request.query_params['userId'])
        serializer = RoleSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def cancel(self, request, *args, **kwargs):
        """通过用户id取消当前授权角色"""
        current_user = Users(id=request.data['userId'])
        selected_role = Role(id=request.data['roleId'])
        # 单纯去掉用户和角色的多对多关系，不删除任意一方数据
        current_user.role.remove(selected_role)
        return JsonResponse(msg="取消授权成功")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def cancel_all(self, request, *args, **kwargs):
        """通过用户id取消所有授权角色"""
        current_user = Users(id=request.GET.get("userId"))
        selected_roles = Role(id=request.GET.get("roleIds"))
        selected_roles_list = map(int, selected_roles.id.split(','))
        current_user.role.remove(*selected_roles_list)
        return JsonResponse(msg="批量取消授权成功")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def select_all(self, request, *args, **kwargs):
        """通过用户id为所选角色授权"""
        current_user = Users(id=request.GET.get("userId"))
        selected_roles = Role(id=request.GET.get("roleIds"))
        selected_roles_list = map(int, selected_roles.id.split(','))
        current_user.role.add(*selected_roles_list)
        return JsonResponse(msg="批量添加授权成功")
