# -*- coding: utf-8 -*-

import json
from datetime import datetime
from api.ptms.models import Job, JobLog, TestLog


class Operate():
    def __init__(self, data) -> None:
        self.cases = data['cases']
        self.job_id = data['id']
        self.creator_id = data['creator']
        self.dept_belong_id = data['dept_belong_id']

    def init_joblog(self):
        """新增执行日志"""
        joblog_data = {
            "job_id": self.job_id,
            "creator_id": self.creator_id,
            "dept_belong_id": self.dept_belong_id,
        }
        return JobLog.objects.create(**joblog_data)

    def init_testlog(self, joblog_id):
        """新增用例日志"""
        for case in self.cases:
            testlog_data = {
                "joblog_id": joblog_id,
                "testcase_id": case['id'],
                "creator_id": self.creator_id,
                "dept_belong_id": self.dept_belong_id,
            }
            return TestLog.objects.create(**testlog_data)

        return JobLog.objects.filter(joblog=joblog_id)
    
    def update_joblog_status(self,joblog_id,status):
        """更新执行日志状态"""
        return JobLog.objects.filter(joblog=joblog_id).update(status=status)

    def update_joblog_result(self,joblog_id):
        """更新执行日志结果"""
        return JobLog.objects.filter(joblog=joblog_id).update(endTime=datetime.now())

    def update_testlog_status(self,joblog_id,case,status):
        """更新用例状态"""
        return TestLog.objects.filter(joblog=joblog_id).filter(testcase=case['id']).update(status=status)

    def update_testlog_result(self, joblog_id, case):
        """更新用例日志"""
        testlog_data = {
            "status": case['status'],
            "actual": case['actual'],
            "detail": case['detail'],
            "endTime": datetime.now()
        }
        return TestLog.objects.filter(joblog=joblog_id).filter(testcase=case['id']).update(**testlog_data)

    def update_job_progress(self, progress):
        """更新任务进度条"""
        return Job.objects.filter(self.job_id).update(progress=progress)

    def update_job_stauts(self, status):
        """更新任务状态"""
        return Job.objects.filter(self.job_id).update(status=status)
