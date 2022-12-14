# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.json_response import JsonResponse
from api.utils.viewset import CustomModelViewSet
from api.tms.utils.job.run import Run
from api.tms.models import Job
from api.tms.job.serializers import *

from inspect import isfunction, getmembers
from apscheduler.jobstores.base import JobLookupError
from django_apscheduler.models import DjangoJobExecution
from api.tms.utils.job.core import scheduler
from django_apscheduler.jobstores import DjangoJobStore, register_events, register_job


def run_job():
    print('hello!!!')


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
        try:
            # start_time = json_body['start_time']
            # start_time = start_time.split(':')
            # hour = int(start_time[0])
            # minute = int(start_time[1])
            # second = int(start_time[2])
            # args = json_body['data']
            # kwargs = {
            #     "username": username,
            #     "password": password,
            # }
            job = scheduler.add_job(self.timed_task, 'interval',
                              minutes=2000, args=[args, kwargs])
            register_events(scheduler)
            scheduler.start()
        except Exception as e:
            print(e)
        return JsonResponse(msg="执行成功")

    def timed_task(self, args, kwargs):
        print(".......")
