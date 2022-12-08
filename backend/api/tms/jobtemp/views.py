# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.tms.models import JobTemp
from api.tms.models import TestCase
from api.tms.jobtemp.serializers import *
from api.tms.testcase.serializers import TestCaseSerializer
from api.tms.jobtemp.utils.run import RunJob
from api.utils.json_response import JsonResponse


class JobTempViewSet(CustomModelViewSet):
    """
    在线用户管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = JobTemp.objects.all()
    serializer_class = JobTempSerializer
    create_serializer_class = JobTempCreateUpdateSerializer
    update_serializer_class = JobTempCreateUpdateSerializer

    @action(methods=['PUT'], detail=False, permission_classes=[])
    def run(self, request, *args, **kwargs):
        data = request.data
        queryset = TestCase.objects.filter(id__in=data['tcs'])
        data['tcs'] = TestCaseSerializer(
            queryset, many=True, request=request).data
        data = RunJob(data).main()
        return JsonResponse(msg="执行成功")
