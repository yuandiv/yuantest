# -*- coding: utf-8 -*-

from apps.tms.models import Job, JobExecution, JobLog
from datetime import datetime
from .core_init import CoreInit


class Operate(CoreInit):
    def __init__(self, instance: object,job_execution_id:str=None) -> None:
        self.instance = instance
        self.job_execution_id = job_execution_id if job_execution_id else self.init_execution(self.instance.id)

    def init_testlog(self):
        """初始化用例日志"""
        joblog_list = []
        tcs = self.instance.tcs.all()
        for tc in tcs:
            joblog_data = {
                "testcase_id": tc.id,
                "job_id": self.instance.id,
                "job_execution_id": self.job_execution_id,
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
                "creator_id": self.instance.creator_id,
                "dept_belong_id": self.instance.dept_belong_id,
            }
            joblog_list.append(joblog_data)
        self.save(JobLog, joblog_list)

    def init_execution(self):
        job_execution = JobExecution.objects.create(
            job_id=self.instance.id,
            run_time=datetime.now(),
            status=JobExecution.RUNING
        )
        return job_execution.id

    def update_job(self, **kwargs):
        """更新执行日志"""
        return Job.objects.filter(id=self.instance.id).update(**kwargs)

    def update_testlog(self, tc, **kwargs):
        """更新用例日志"""
        # job_execution_id = JobExecution.objects.filter(job=self.instance.id).filter(testcase=tc.id).order_by('-create_time').first().id
        return JobLog.objects.filter(job_execution=self.job_execution_id).update(**kwargs)
