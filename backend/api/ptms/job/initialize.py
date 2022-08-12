# -*- coding: utf-8 -*-

import os
import time
import django
import datetime
from api.utils.core_initialize import CoreInitialize

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'application.settings')
django.setup()

from api.ptms.models import Job,JobLog,TestLog

class Initialize(CoreInitialize):
    def __init__(self,job_id, reset=False, creator_id=None):
        super().__init__(reset, creator_id)
        self.job_id = job_id
        self.joblog_id = int(round(time.time()*1000))

    def init_joblog(self,data):
        """
        初始化执行日志
        """
        self.joblog_data = [
            {
                "id": self.joblog_id,
                "dept_belong_id": data['dept_belong_id'],
                "updateTime": datetime.datetime.now(),
                "createTime": datetime.datetime.now(),
                "status": '0',
                "creator_id": self.creator_id,
                "job_id": self.job_id
            }
        ]
        return self.save(JobLog, self.joblog_data, "执行日志")

    def init_testlog(self,data, cases):
        """
        初始化用例日志
        """
        self.testlog_data = []
        for case in cases:
            test_log ={
                "id": self.joblog_id + case[id],
                "dept_belong_id": data['dept_belong_id'],
                "updateTime": datetime.datetime.now(),
                "createTime": datetime.datetime.now(),
                "status": '0',
                "creator_id": self.creator_id,
                "joblog_id": self.joblog_id,
                "testcase_id": case['id'],
            }
            self.testlog_data.append(test_log)
        return self.save(TestLog, self.testlog_data, "用例日志")
