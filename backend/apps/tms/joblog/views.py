# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.tms.models import JobLog
from apps.tms.joblog.serializers import *
from apps.tms.joblog.resources import *

class JobLogViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = JobLog.objects.all()
    serializer_class = JobLogSerializer
    list_serializer_class = JobLogListSerializer
    create_serializer_class = JobLogCreateUpdateSerializer
    update_serializer_class = JobLogCreateUpdateSerializer
    export_resources = JobLogResources