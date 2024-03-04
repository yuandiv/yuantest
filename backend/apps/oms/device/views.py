# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.oms.models import Device
from apps.oms.device.serializers import *
from apps.oms.device.resources import *
from apps.oms.device.filters import *


class DeviceViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Device.objects.all()
    serializer_class = DeviceSerializer
    filter_class = DeviceFilter
    import_resources = DeviceResouces
    export_resources = DeviceResouces
