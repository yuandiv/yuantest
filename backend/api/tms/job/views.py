# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.tms.models import Job
from api.tms.models import TestCase
from api.tms.job.serializers import *
from api.tms.testcase.serializers import TestCaseSerializer
from api.tms.job.utils.run import RunJob
from api.utils.json_response import JsonResponse


class JobViewSet(CustomModelViewSet):
    """
    在线用户管理接口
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
        data = request.data
        # cases = data['cases'].split(',')
        # queryset = TestCase.objects.filter(number__in=cases)
        # data['cases'] = TestCaseSerializer(
        #     queryset, many=True, request=request).data
        data = RunJob(data).main()
        return JsonResponse(data=data)
