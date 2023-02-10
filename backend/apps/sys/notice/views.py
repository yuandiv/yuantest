# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse
from apps.sys.models import Notice
from apps.sys.notice.serializers import *


class NoticeViewSet(CustomModelViewSet):
    """
    字典管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Notice.objects.all()
    serializer_class = NoticeSerializer
