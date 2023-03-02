# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from utils.formatter import list2tree
from apps.sms.models import Protocol
from rest_framework.decorators import action
from apps.sms.protocol.serializers import *
from apps.sms.protocol.resources import *


class ProtocolViewSet(CustomModelViewSet):
    """
    协议类型接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Protocol.objects.all()
    serializer_class = ProtocolSerializer
    import_export_resources = ProtocolResouces

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = self.filter_queryset(self.get_queryset())
        serializer = ProtocolSerializer(
            queryset, many=True, request=request)
        data = list2tree(serializer.data)
        return JsonResponse(data=data, msg="获取成功")
