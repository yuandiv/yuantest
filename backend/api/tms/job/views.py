# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.json_response import JsonResponse
from api.utils.viewset import CustomModelViewSet
from api.tms.utils.run import Run
from api.tms.models import Job
from api.tms.job.serializers import *
from .task import my_task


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
        # data = Run(request.data).main()
        # 将my_task任务加入到celery队列中
        # 如果my_task函数有参数，可通过delay()传递
        # 例如 my_task(a, b), my_task.delay(10, 20)
        my_task.delay()
        return JsonResponse(msg="执行成功")
