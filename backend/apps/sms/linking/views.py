# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from utils.formatter import list2tree
from apps.sms.models import Linking
from rest_framework.decorators import action
from apps.sms.linking.serializers import *
from apps.sms.linking.resources import *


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
