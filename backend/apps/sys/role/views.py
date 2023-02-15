# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from utils.viewset import CustomModelViewSet
from utils.json_response import JsonResponse
from apps.sys.models import Role, Users
from apps.sys.user.serializers import UserSerializer
from apps.sys.role.serializers import *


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

    @action(methods=['PUT'], detail=True, permission_classes=[IsAuthenticated])
    def change_status(self, request, *args, **kwargs):
        """修改状态"""
        instance = Role.objects.filter(id=kwargs.get('pk')).first()
        if instance:
            instance.status = request.data['status']
            instance.save()
            return JsonResponse(data={'status': instance.status}, msg="修改成功")
        else:
            return JsonResponse(msg="修改失败")

    @action(methods=['GET'], detail=False, permission_classes=[])
    def get_related(self, request, *args, **kwargs):
        """通过用户id获取授权角色列表"""
        qs1 = Role.objects.get(id=request.query_params['roleId'])
        qs2 = qs1.sys_users_role.all()
        serializer = UserSerializer(qs2, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def get_unrelated(self, request, *args, **kwargs):
        """通过用户id获取未授权角色列表"""
        qs = Users.objects.exclude(role=request.query_params['roleId'])
        serializer = UserSerializer(qs, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def add_unrelated(self, request, *args, **kwargs):
        """通过用户id为所选角色授权"""
        qs = Role.objects.get(id=request.data.get('roleId'))
        qs.sys_users_role.add(*request.data.get("userIds"))
        return JsonResponse(msg="添加授权成功")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def remove_related(self, request, *args, **kwargs):
        """通过用户id取消所有授权角色"""
        qs = Role.objects.get(id=request.data.get('roleId'))
        qs.sys_users_role.remove(*request.data.get("userIds"))
        return JsonResponse(msg="取消授权成功")
