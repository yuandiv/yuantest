# -*- coding: utf-8 -*-

from apps.tms.models import Job, JobExecution, JobLog
from datetime import datetime
from .core_init import CoreInit


class Operate(CoreInit):
    def __init__(self, job: object,job_execution:str=None) -> None:
        self.__job = job
        self.__job_execution = job_execution if job_execution else self.init_execution()

    def init_testlog(self):
        """初始化用例日志"""
        joblog_list = []
        tcs = self.__job.tcs.all()
        for tc in tcs:
            joblog_data = {
                "testcase_id": tc.id,
                "job_id": self.__job.id,
                "job_execution_id": self.__job_execution.id,
                "product_id": tc.product_id,
                "module_id": tc.module_id,
                "number": tc.number,
                "name": tc.name,
                "level": tc.level,
                "type": tc.type,
                "stage": tc.stage,
                "isauto": tc.isauto,
                "precondition": tc.precondition,
                "steps": tc.steps,
                "creator_id": self.__job.creator_id,
                "dept_belong_id": self.__job.dept_belong_id,
            }
            joblog_list.append(joblog_data)
        self.save(JobLog, joblog_list)

    def init_execution(self):
        job_execution = JobExecution.objects.create(
            job_id=self.__job.id,
            run_time=datetime.now(),
            status=JobExecution.RUNING
        )
        return job_execution

    def update_job(self, **kwargs):
        """更新执行日志"""
        return Job.objects.filter(id=self.__job.id).update(**kwargs)

    def update_testlog(self, tc, **kwargs):
        """更新用例日志"""
        # job_execution_id = JobExecution.objects.filter(job=self.__job.id).filter(testcase=tc.id).order_by('-create_time').first().id
        return JobLog.objects.filter(job_execution=self.__job_execution.id).update(**kwargs)
