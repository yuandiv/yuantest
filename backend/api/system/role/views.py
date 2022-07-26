# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.system.models import Role,Users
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
        """通过角色id获取该角色用于的部门"""
        queryset = Role.objects.filter(id=kwargs.get('pk'))
        serializer = RoleDeptTreeselectSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def allocated(self, request, *args, **kwargs):
        """通过角色id获取该授权用户列表"""
        queryset = Users.objects.filter(role__id__contains=request.query_params['roleId'],is_superuser = False)
        serializer = UserSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def unallocated(self, request, *args, **kwargs):
        """通过角色id获取未授权用户列表"""
        queryset = Users.objects.exclude(role__id__contains=request.query_params['roleId']).exclude(is_superuser = True)
        serializer = UserSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def cancel(self, request, *args, **kwargs):
        """通过角色id取消当前用户授权"""
        current_role = Role(id=request.data['roleId'])
        selected_user = Users(id=request.data['userId'])        
        selected_user.role.remove(current_role)  
        return JsonResponse(msg="取消授权成功")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def cancel_all(self, request, *args, **kwargs):
        """通过角色id取消所有用户授权"""
        current_role = Role(id=request.GET.get("roleId"))
        selected_users = Users(id=request.GET.get("userIds"))
        selected_users_list = map(int, selected_users.id.split(','))
        current_role.users.remove(*selected_users_list)      
        return JsonResponse(msg="批量取消授权成功")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def select_all(self, request, *args, **kwargs):
        """通过角色id为所选用户授权"""
        current_role = Role(id=request.GET.get("roleId"))
        selected_users = Users(id=request.GET.get("userIds"))
        selected_users_list = map(int, selected_users.id.split(','))
        current_role.users.add(*selected_users_list)            
        return JsonResponse(msg="批量添加授权成功")