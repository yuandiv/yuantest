# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.stms.models import PFJobLog
from api.stms.joblog.serializers import *


class JobLogViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = PFJobLog.objects.all()
    serializer_class = JobLogSerializer
