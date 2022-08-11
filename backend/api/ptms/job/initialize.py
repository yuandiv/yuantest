# -*- coding: utf-8 -*-

import os
from uuid import uuid4
import django
import datetime
from api.utils.core_initialize import CoreInitialize

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'application.settings')
django.setup()

from api.ptms.models import Job,JobLog,TestLog


class Initialize(CoreInitialize):
    creator_id = 1
    job_id = None
    joblog_id = uuid4()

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
                "status": 0,
                "creator_id": self.creator_id,
                "job_id": self.job_id
            }
        ]
        self.save(JobLog, self.joblog_data, "执行日志")

    def init_testlog(self,data):
        """
        初始化用例日志
        """
        self.testlog_data = [
            {
                "id": self.joblog_id,
                "dept_belong_id": data['dept_belong_id'],
                "updateTime": datetime.datetime.now(),
                "createTime": datetime.datetime.now(),
                "status": 0,
                "creator_id": self.creator_id,
                "job_id": self.job_id
            }
        ]
        self.save(TestLog, self.testlog_data, "用例日志")
