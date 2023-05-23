# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from utils.formatter import list2tree
from apps.pts.models import Linking
from rest_framework.decorators import action
from apps.pts.linking.serializers import *
from apps.pts.linking.resources import *


class LinkingViewSet(CustomModelViewSet):
    """
    解析用例视图
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Linking.objects.all()
    serializer_class = LinkingSerializer
    import_export_resources = LinkingResouces

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = self.filter_queryset(
            self.get_queryset())
        serializer = LinkingTreeSelectSerializer(
            queryset, many=True, request=request)
        return JsonResponse(data=serializer.data, msg="获取成功")