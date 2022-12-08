# -*- coding: utf-8 -*-

from api.tms.models import Job, TestLog
from api.tms.utils.core_init import CoreInit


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
            "invokeScript": self.data.get('invokeScript'),
            "cronExpression": self.data.get('cronExpression'),
            "startTime": self.data.get('startTime'),
            "endTime": self.data.get('endTime'),
            "creator_id": self.data.get('creator'),
            "dept_belong_id": self.data.get('dept_belong_id'),
            "percentage": 0,
            "status": "2",
        }]
        return self.save(Job, Job_list)[0].id

    def init_testlog(self):
        """新增用例日志"""
        testlog_list = []
        for case in self.data['tcs']:
            testlog_data = {
                "testcase_id": case.get('id'),
                "job_id": self.job,
                "product_id": case.get('product'),
                "module_id": case.get('module'),
                "field_id": case.get('field'),
                "bugs": [str(ele.get("id")) for ele in case.get('bugs')],
                "reqs": [str(ele.get("id")) for ele in case.get('reqs')],
                "tcs": [str(ele.get("id")) for ele in case.get('tcs')],
                "number": case.get('number'),
                "name": case.get('name'),
                "level": case.get('level'),
                "type": case.get('type'),
                "stage": case.get('stage'),
                "isauto": case.get('isauto'),
                "precondition": case.get('precondition'),
                "steps": case.get('steps'),
                "creator_id": self.data.get('creator'),
                "dept_belong_id": self.data.get('dept_belong_id'),
            }
            testlog_list.append(testlog_data)
        self.save(TestLog, testlog_list)

    def update_job(self, *args, **kwargs):
        """更新执行日志"""
        return Job.objects.filter(id=self.job).update(**kwargs)

    def update_testlog(self, case, *args, **kwargs):
        """更新用例日志"""
        return TestLog.objects.filter(job=self.job).filter(tc=case.get('id')).update(**kwargs)
