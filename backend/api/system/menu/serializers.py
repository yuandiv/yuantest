# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.system.menu.models import *
from rest_framework import serializers, status

# class MenuButtonSerializer(CustomModelSerializer):
#     """
#     菜单按钮-序列化器
#     """

#     class Meta:
#         model = MenuButton
#         fields = "__all__"
#         read_only_fields = ["id"]


class MenuSerializer(CustomModelSerializer):
    """
    菜单表的简单序列化器
    """
    # menuPermission = serializers.SerializerMethodField(read_only=True)

    # def get_menuPermission(self, instance):
    #     queryset = MenuButton.objects.filter(menu=instance.id).order_by(
    #         '-name').values_list('name', flat=True)
    #     if queryset:
    #         return queryset
    #     else:
    #         return None

    class Meta:
        model = Menu
        fields = "__all__"
        read_only_fields = ["id"]


class MenuCreateSerializer(CustomModelSerializer):
    """
    菜单表的创建序列化器
    """
    name = serializers.CharField(required=False)

    class Meta:
        model = Menu
        fields = "__all__"
        read_only_fields = ["id"]

class WebRouterSerializer(CustomModelSerializer):
    """
    前端菜单路由的简单序列化器
    """
    path = serializers.CharField(source="web_path")
    title = serializers.CharField(source="name")
    # menuPermission = serializers.SerializerMethodField(read_only=True)

    # def get_menuPermission(self, instance):
    #     # 判断是否是超级管理员
    #     if self.request.user.is_superuser:
    #         # return Button.objects.values_list('value', flat=True)
    #         return MenuButton.objects.values_list('value', flat=True)
    #     else:
    #         # 根据当前角色获取权限按钮id集合
    #         permissionIds = self.request.user.role.values_list(
    #             'permission', flat=True)
    #         queryset = MenuButton.objects.filter(
    #             id__in=permissionIds, menu=instance.id).values_list('value', flat=True)
    #         if queryset:
    #             return queryset
    #         else:
    #             return None

    class Meta:
        model = Menu
        fields = "__all__"
        read_only_fields = ["id"]

# class MenuPermissonSerializer(CustomModelSerializer):
#     """
#     菜单的按钮权限
#     """
#     menuPermission = MenuButtonSerializer(many=True, read_only=True)

#     class Meta:
#         model = Menu
#         fields = '__all__'
