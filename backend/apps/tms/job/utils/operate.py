# -*- coding: utf-8 -*-

from apps.tms.models import Job, JobExecution, JobLog
from datetime import datetime
from .core_init import CoreInit
from .core_result import Status


class Operate(CoreInit):

    def __init__(self, job: object) -> None:
        self.job = job
        self.job_execution = self.init_execution()

    def init_execution(self):
        """初始化任务执行记录"""
        job_execution = JobExecution.objects.create(
            job_id=self.job.id,
            run_time=datetime.now(),
            status=Status.RUNNING
        )
        return job_execution

    def update_execution(self, **kwargs):
        """更新任务执行记录"""
        return JobExecution.objects.filter(id=self.job_execution.id).update(**kwargs)

    def update_job(self, **kwargs):
        """更新任务"""
        return Job.objects.filter(id=self.job.id).update(**kwargs)

    def init_testlog(self):
        """初始化任务执行用例"""
        joblog_list = []
        tcs = self.job.tcs.all()
        for tc in tcs:
            joblog_data = {
                "testcase_id": tc.id,
                "job_id": self.job.id,
                "job_execution_id": self.job_execution.id,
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
                "creator_id": self.job.creator_id,
                "dept_belong_id": self.job.dept_belong_id,
            }
            joblog_list.append(joblog_data)
        self.save(JobLog, joblog_list)

    def update_testlog(self, tc, **kwargs):
        """更新任务执行用例"""
        return JobLog.objects.filter(job_execution=self.job_execution.id).filter(testcase=tc.id).update(**kwargs)
