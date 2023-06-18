# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from utils.converter import *


class DeviceViewSet(CustomModelViewSet):
    """
    工具管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    @action(methods=['GET'], detail=False, permission_classes=[])
    def get(self, request, *args, **kwargs):
        """通过用户id获取授权角色列表"""
        data = ''
        return JsonResponse(data=data)
