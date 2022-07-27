# -*- coding: utf-8 -*-

from django.utils.translation import gettext_lazy as _
from django.contrib.auth.hashers import make_password
from rest_framework.decorators import action
from rest_framework.permissions import IsAuthenticated
from api.system.models import Users
from api.system.user.serializers import *
from api.system.role.serializers import RoleSerializer
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse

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
    filter_fields = ['name', 'username', 'gender', 'is_active', 'dept',]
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
        """获取当前用户信息"""
        user = request.user
        result = {
            "permissions": ["*:*:*"],
            "roles": ["admin"],
            "user": {
                'admin': user.is_superuser,
                'avatar': user.avatar,
                'creator': user.creator,
                'create_time': user.create_time,
                'delFlag': '0',
                # 'dept': {
                #     'parent': user.dept.parent,

                # },
                # 'dept_id': user.dept_id,
                'email': user.email,
                'last_login': user.last_login,
                'username': user.username,

            }
        }
        return JsonResponse(data=result, msg="获取成功")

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
            return JsonResponse(data={'status':instance.status}, msg="修改成功")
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

    @action(methods=['GET'], detail=False, permission_classes=[])
    def allocated(self, request, *args, **kwargs):
        """通过用户id获取授权角色列表"""
        queryset = Role.objects.filter(users__id__contains=request.query_params['userId'])
        serializer = RoleSerializer(queryset, many=True)
        return JsonResponse(data=serializer.data)

    @action(methods=['GET'], detail=False, permission_classes=[])
    def unallocated(self, request, *args, **kwargs):
        """通过用户id获取未授权角色列表"""
        queryset = Role.objects.exclude(users__id__contains=request.query_params['userId'])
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