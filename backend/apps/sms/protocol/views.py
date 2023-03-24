# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from utils.formatter import list2tree
from apps.sms.models import ProtocolType
from rest_framework.decorators import action
from apps.sms.protocol.serializers import *
from apps.sms.protocol.resources import *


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
    import_export_resources = ProtocolTypeResouces


class ProtocolFieldViewSet(CustomModelViewSet):
    """
    协议字段接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = ProtocolField.objects.all()
    serializer_class = ProtocolFieldSerializer
    import_export_resources = ProtocolFieldResouces


class ProtocolFolderViewSet(CustomModelViewSet):
    """
    协议字段接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = ProtocolFolder.objects.all()
    serializer_class = ProtocolFolderSerializer

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = self.filter_queryset(self.get_queryset())
        serializer = ProtocolFolderTreeSelectSerializer(
            queryset, many=True, request=request)
        data = list2tree(serializer.data)
        return JsonResponse(data=data, msg="获取成功")
