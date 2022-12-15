# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.json_response import JsonResponse
from api.utils.viewset import CustomModelViewSet
from api.tms.utils.job.run import Run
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
    create_serializer_class = JobCreateUpdateSerializer
    update_serializer_class = JobCreateUpdateSerializer

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def run(self, request, *args, **kwargs):
        data = Run(request.data).main()
        return JsonResponse(msg="执行成功")
