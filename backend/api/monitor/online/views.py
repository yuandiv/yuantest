# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.monitor.models import Online
from api.monitor.online.serializers import *

class OnlineViewSet(CustomModelViewSet):
    """
    在线用户管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Online.objects.all()
    serializer_class = OnlineSerializer