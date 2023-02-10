# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse
from apps.system.models import WhiteList
from apps.system.whitelist.serializers import *


class WhiteListViewSet(CustomModelViewSet):
    """
    接口白名单
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = WhiteList.objects.all()
    serializer_class = WhiteListSerializer
    # permission_classes = []
