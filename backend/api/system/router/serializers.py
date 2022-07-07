# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.system.menu.models import *
from rest_framework import serializers, status

class RouterMetaSerializer(CustomModelSerializer):
    """
    子路由-序列化器
    """
    title = serializers.CharField(source="name")
    class Meta:
        model = Menu
        fields = ['icon', 'link','cache','title']


class RouterSerializer(CustomModelSerializer):
    """
    前端菜单路由的简单序列化器
    """
    # menuPermission = serializers.SerializerMethodField(read_only=True)
    children = serializers.SerializerMethodField(read_only=True)
    meta = serializers.SerializerMethodField(read_only=True)

    # def get_menuPermission(self, instance):
    #     # 判断是否是超级管理员
    #     if self.request.user.is_superuser:
    #         return Button.objects.values_list('value', flat=True)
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

    def get_children(self,instance):
        queryset = Menu.objects.filter(parent=instance.id)
        if(queryset):
            return RouterSerializer(queryset, many=True, request=self.request).data
        else:
            return None

    def get_meta(self,instance):
        queryset = Menu.objects.filter(id=instance.id)
        if(queryset):
            return RouterMetaSerializer(queryset, many=True, request=self.request).data[0]
        else:
            return None

    class Meta:
        model = Menu
        fields = "__all__"
        read_only_fields = ["id"]

