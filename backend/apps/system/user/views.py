# -*- coding: utf-8 -*-

from django.utils.translation import gettext_lazy as _
from django.contrib.auth.hashers import make_password
from rest_framework.decorators import action
from rest_framework.permissions import IsAuthenticated
from apps.system.models import Users, Menu, Role
from apps.system.user.serializers import *
from apps.system.role.serializers import RoleSerializer
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse


class UserViewSet(CustomModelViewSet):
    """
    用户接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Users.objects.exclude(is_superuser=1).all()
    serializer_class = UserSerializer
    create_serializer_class = UserCreateSerializer
    update_serializer_class = UserUpdateSerializer
    filter_fields = ['name', 'username', 'gender', 'is_active', 'dept', ]
    # filter_fields = {
    #     'name': ['icontains'],
    #     'username': ['icontains'],
    #     'gender': ['icontains'],
    #     'is_active': ['icontains'],
    #     'dept': ['exact'],
    # }
    search_fields = ['username', 'name', 'gender', 'dept__name', 'role__name']
    # 导出
    export_field_label = ['用户账号', '用户名称', '用户邮箱', '手机号码',
                          '用户性别', '帐号状态', '最后登录时间', '部门名称', '部门负责人']
    export_serializer_class = ExportUserProfileSerializer
    # 导入
    import_serializer_class = UserProfileImportSerializer
    import_field_dict = {'username': '登录账号', 'name': '用户名称', 'email': '用户邮箱', 'mobile': '手机号码',
                         'gender': '用户性别(男/女/未知)',
                         'is_active': '帐号状态(启用/禁用)', 'password': '登录密码', 'dept': '部门ID', 'role': '角色ID'}

    @action(methods=['GET'], detail=False, permission_classes=[IsAuthenticated])
    def get_info(self, request):
        """修改当前用户信息"""
        user = request.user
        data = {
            "permissions": ["*:*:*"],
            "roles": ["admin"],
            "user": {
                'admin': user.is_superuser,
                'avatar': user.avatar,
                'create_time': user.create_time,
                'delFlag': '0',
                'email': user.email,
                'last_login': user.last_login,
                'username': user.username,
            }
        }
        if (not user.is_superuser):
            permissions_list = user.role.values_list('menu__id', flat=True)
            permissions = Menu.objects.filter(id__in=permissions_list).exclude(
                perms=None).values_list('perms', flat=True)
            roles = user.role.values_list('key', flat=True)
            data['permissions'] = permissions
            data['roles'] = roles
            data['user'] = UserSerializer(user, request=request).data
        return JsonResponse(data=data, msg="获取成功")

    @action(methods=['PUT'], detail=False, permission_classes=[IsAuthenticated])
    def update_info(self, request):
        """修改当前用户信息"""
        user = request.user
        Users.objects.filter(id=user.id).update(**request.data)
        return JsonResponse(data=None, msg="修改成功")

    @action(methods=['PUT'], detail=True, permission_classes=[IsAuthenticated])
    def change_password(self, request, *args, **kwargs):
        """密码修改"""
        instance = Users.objects.filter(id=kwargs.get('pk')).first()
        data = request.data
        old_pwd = data.get('oldPassword')
        new_pwd = data.get('newPassword')
        new_pwd2 = data.get('newPassword2')
        if instance:
            if new_pwd != new_pwd2:
                return JsonResponse(msg="两次密码不匹配")
            elif instance.check_password(old_pwd):
                instance.password = make_password(new_pwd)
                instance.save()
                return JsonResponse(data=None, msg="修改成功")
            else:
                return JsonResponse(msg="旧密码不正确")
        else:
            return JsonResponse(msg="未获取到用户")

    @action(methods=['PUT'], detail=True, permission_classes=[IsAuthenticated])
    def change_status(self, request, *args, **kwargs):
        """修改状态"""
        instance = Users.objects.filter(id=kwargs.get('pk')).first()
        if instance:
            instance.status = request.data['status']
            instance.save()
            return JsonResponse(data={'status': instance.status}, msg="修改成功")
        else:
            return JsonResponse(msg="修改失败")

    @action(methods=['PUT'], detail=False)
    def reset_password(self, request, pk):
        """密码重置"""
        instance = Users.objects.filter(id=pk).first()
        data = request.data
        new_pwd = data.get('newPassword')
        new_pwd2 = data.get('newPassword2')
        if instance:
            if new_pwd != new_pwd2:
                return JsonResponse(msg="两次密码不匹配")
            else:
                instance.password = make_password(new_pwd)
                instance.save()
                return JsonResponse(data=None, msg="修改成功")
        else:
            return JsonResponse(msg="未获取到用户")


class UserProfileViewSet(CustomModelViewSet):
    """
    用户接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Users.objects.all()
    serializer_class = UserProfileSerializer

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def updatePwd(self, request, *args, **kwargs):
        """UserProfile更新用户密码"""
        return JsonResponse(msg="批量取消授权成功")

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def avatar(self, request, *args, **kwargs):
        """UserProfile上传用户图像"""
        return JsonResponse(msg="批量取消授权成功")


class AuthUserViewSet(CustomModelViewSet):
    """
    用户接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Users.objects.exclude(is_superuser=1).all()
    serializer_class = UserSerializer

    @action(methods=['GET'], detail=False, permission_classes=[])
    def allocated(self, request, *args, **kwargs):
        """通过角色id获取该授权用户列表"""
        queryset = Users.objects.filter(
            role__id__contains=request.query_params['roleId'], is_superuser=False)
        serializer = UserSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def unallocated(self, request, *args, **kwargs):
        """通过角色id获取未授权用户列表"""
        queryset = Users.objects.exclude(
            role__id__contains=request.query_params['roleId']).exclude(is_superuser=True)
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
