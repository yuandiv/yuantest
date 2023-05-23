# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.pts.models import Parsing
from apps.pts.parsing.serializers import *
from apps.pts.parsing.resources import *


class ParsingViewSet(CustomModelViewSet):
    """
    解析用例视图
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Parsing.objects.all()
    serializer_class = ParsingSerializer
    import_export_resources = ParsingResouces

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = self.filter_queryset(
            self.get_queryset())
        serializer = ParsingTreeSelectSerializer(
            queryset, many=True, request=request)
        return JsonResponse(data=serializer.data, msg="获取成功")