# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.json_response import JsonResponse
from api.utils.viewset import CustomModelViewSet
from api.tms.utils.run import Run
from api.tms.models import Job, TestCase
from api.tms.job.serializers import *
from api.tms.testcase.serializers import TestCaseSerializer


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

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def run(self, request, *args, **kwargs):
        data = request.data
        queryset = TestCase.objects.filter(id__in=data['tcs'])
        data['tcs'] = TestCaseSerializer(
            queryset, many=True, request=request).data
        data = Run(data).main()
        return JsonResponse(msg="执行成功")
