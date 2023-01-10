# -*- coding: utf-8 -*-

from api.tms.models import Job, JobExecution, JobLog
from datetime import datetime
from .core_init import CoreInit


class Operate(CoreInit):
    def __init__(self, instance: object = None, job: str = None) -> None:
        self.__instance = instance
        self.__job = job if job else self.init_job()

    def init_job(self):
        """初始化执行日志"""
        Job_list = [{
            "jobtemp_id": self.__instance.id,
            "product_id": self.__instance.product_id,
            "dut_id": self.__instance.dut_ip,
            "env_id": self.__instance.env_ip,
            "owner_id": self.__instance.owner,
            "tcs": [str(ele.get("id")) for ele in self.__instance.get('tcs')],
            "name":self.__instance.name,
            "type": self.__instance.type,
            "group": self.__instance.group,
            "policy": self.__instance.policy,
            "script": self.__instance.script,
            "cron": self.__instance.cron,
            "create_time": datetime.now(),
            "creator_id": self.__instance.creator,
            "dept_belong_id": self.__instance.dept_belong_id,
            "percentage": 0,
            "status": "2",
        }]
        return self.save(Job, Job_list)[0].id

    def init_log(self):
        """新增用例日志"""
        joblog_list = []
        tcs = self.__instance.tcs.all()
        for tc in tcs:
            joblog_data = {
                "testcase_id": tc.id,
                "job_id": self.__job,
                "job_execution_id": self.init_execution(),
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
                "creator_id": self.__instance.creator_id,
                "dept_belong_id": self.__instance.dept_belong_id,
            }
            joblog_list.append(joblog_data)
        self.save(JobLog, joblog_list)

    def init_execution(self):
        job_execution = JobExecution.objects.create(
            job_id=self.__job,
            run_time=datetime.now(),
            status=JobExecution.RUNING
        )
        return job_execution.id

    def update_job(self, **kwargs):
        """更新执行日志"""
        return Job.objects.filter(id=self.__job).update(**kwargs)

    def update_log(self, tc, **kwargs):
        """更新用例日志"""
        return JobLog.objects.filter(job=self.__job).filter(testcase=tc.id).update(**kwargs)
