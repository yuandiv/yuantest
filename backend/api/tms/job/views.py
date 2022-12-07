# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.tms.models import Job
from api.tms.job.serializers import *


class JobViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Job.objects.all()
    serializer_class = JobSerializer
