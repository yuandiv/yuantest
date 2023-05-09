# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from utils.formatter import list2tree
from apps.sms.models import Filtering
from rest_framework.decorators import action
from apps.sms.filtering.serializers import *
from apps.sms.filtering.resources import *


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
