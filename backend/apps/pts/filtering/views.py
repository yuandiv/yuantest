# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.pts.models import Filtering
from apps.pts.filtering.serializers import *
from apps.pts.filtering.resources import *


class FilteringViewSet(CustomModelViewSet):
    """
    解析用例视图
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Filtering.objects.all()
    serializer_class = FilteringSerializer
    import_export_resources = FilteringResouces
