# -*- coding: utf-8 -*-

from api.tms.models import Job, JobLog, TestLog


class Operate():
    def __init__(self, data) -> None:
        self.data = data
        self.joblog_id = self.init_joblog()

    def init_joblog(self):
        """初始化执行日志"""
        joblog_data = {
            "job_id": self.data.get('id'),
            "product_id": self.data.get('product'),
            "dut_id": self.data.get('dut'),
            "env_id": self.data.get('env'),
            "owner_id": self.data.get('owner'),
            "tcs": [str(ele.get("id")) for ele in self.data.get('tcs')],
            "type": self.data.get('type'),
            "group": self.data.get('group'),
            "policy": self.data.get('policy'),
            "percentage": self.data.get('percentage'),
            "invokeScript": self.data.get('invokeScript'),
            "cronExpression": self.data.get('cronExpression'),
            "startTime": self.data.get('startTime'),
            "endTime": self.data.get('endTime'),
            "creator_id": self.data.get('creator'),
            "dept_belong_id": self.data.get('dept_belong_id'),
            "status": "1",
        }
        return JobLog.objects.create(**joblog_data).id

    def init_testlog(self):
        """新增用例日志"""
        for case in self.data['tcs']:
            testlog_data = {
                "joblog_id": self.joblog_id,
                "testcase_id": case.get('id'),
                "creator_id": self.data.get('creator'),
                "dept_belong_id": self.data.get('dept_belong_id'),
            }
            TestLog.objects.create(**testlog_data)

    def update_job(self, *args, **kwargs):
        """更新任务"""
        return Job.objects.filter(id=self.data.get('id')).update(**kwargs)

    def update_joblog(self, *args, **kwargs):
        """更新执行日志"""
        return JobLog.objects.filter(id=self.joblog_id).update(**kwargs)

    def update_testlog(self, case, *args, **kwargs):
        """更新用例日志"""
        return TestLog.objects.filter(joblog=self.joblog_id).filter(testcase=case.get('id')).update(**kwargs)
