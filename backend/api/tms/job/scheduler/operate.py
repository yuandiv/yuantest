# -*- coding: utf-8 -*-

from api.tms.models import Job, JobExecution, JobLog
from datetime import datetime
from .core_init import CoreInit


class Operate(CoreInit):
    def __init__(self, data: object = None, job: str = None) -> None:
        self.data = data
        self.job = job if job else self.init_job()

    def init_job(self):
        """初始化执行日志"""
        Job_list = [{
            "jobtemp_id": self.data.get('id'),
            "product_id": self.data.get('product'),
            "dut_id": self.data.get('dut'),
            "env_id": self.data.get('env'),
            "owner_id": self.data.get('owner'),
            "tcs": [str(ele.get("id")) for ele in self.data.get('tcs')],
            "name":self.data.get('name'),
            "type": self.data.get('type'),
            "group": self.data.get('group'),
            "policy": self.data.get('policy'),
            "script": self.data.get('script'),
            "cron": self.data.get('cron'),
            "run_time": self.data.get('run_time'),
            "finished": self.data.get('finished'),
            "creator_id": self.data.get('creator'),
            "dept_belong_id": self.data.get('dept_belong_id'),
            "percentage": 0,
            "status": "2",
        }]
        return self.save(Job, Job_list)[0].id

    def init_log(self):
        """新增用例日志"""
        joblog_list = []
        for tc in self.data['tcs']:
            joblog_data = {
                "testcase_id": tc.get('id'),
                "job_id": self.job,
                "job_execution_id": self.init_execution(),
                "product_id": tc.get('product'),
                "module_id": tc.get('module'),
                # "field_id": tc.get('field'),
                # "bugs": [ele for ele in tc.get('bugs')],
                # "reqs": [ele for ele in tc.get('reqs')],
                # "tcs": [ele for ele in tc.get('tcs')],
                "number": tc.get('number'),
                "name": tc.get('name'),
                "level": tc.get('level'),
                "type": tc.get('type'),
                "stage": tc.get('stage'),
                "isauto": tc.get('isauto'),
                "precondition": tc.get('precondition'),
                "steps": tc.get('steps'),
                "creator_id": self.data.get('creator'),
                "dept_belong_id": self.data.get('dept_belong_id'),
            }
            joblog_list.append(joblog_data)
        self.save(JobLog, joblog_list)

    def init_execution(self):
        job_execution = JobExecution.objects.create(
            job_id=self.job,
            run_time=datetime.now(),
            status=JobExecution.RUNING
        )
        return job_execution.id

    def update_job(self, **kwargs):
        """更新执行日志"""
        return Job.objects.filter(id=self.job).update(**kwargs)

    def update_log(self, tc, **kwargs):
        """更新用例日志"""
        return JobLog.objects.filter(job=self.job).filter(testcase=tc.get('id')).update(**kwargs)
