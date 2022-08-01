# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.ptms.models import ProtocolType,ProtocolField
from api.ptms.protocol.serializers import *

class ProtocolTypeViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = ProtocolType.objects.all()
    serializer_class = ProtocolTypeSerializer

class ProtocolFieldViewSet(CustomModelViewSet):
    """
    协议字段管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = ProtocolField.objects.all()
    serializer_class = ProtocolFieldSerializer
