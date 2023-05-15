# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from utils.formatter import list2tree
from apps.sms.models import Postfix
from rest_framework.decorators import action
from apps.sms.postfix.serializers import *
from apps.sms.postfix.resources import *


class PostfixViewSet(CustomModelViewSet):
    """
    解析用例视图
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Postfix.objects.all()
    serializer_class = PostfixSerializer
    import_export_resources = PostfixResouces
