# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse
from apps.oms.models import Device
from apps.oms.device.serializers import *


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
    import_serializer_class = DeviceImportSerializer
    export_serializer_class = DeviceExportSerializer
    import_field_dict = DeviceImportSerializer.import_field_dict
    export_field_label = DeviceExportSerializer.export_field_label
