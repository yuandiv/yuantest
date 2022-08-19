# -*- coding: utf-8 -*-
import json
from datetime import datetime
from api.ptms.models import Job, JobLog, TestLog
from api.ptms.job.product import Analysis, Filtering, status


class Operate():
    def __init__(self, data) -> None:
        self.cases = data['cases']
        self.job_id = data['id']
        self.creator_id = data['creator']
        self.dept_belong_id = data['dept_belong_id']
        self.joblog_id = self.init_joblog()

    def init_joblog(self):
        """初始化执行日志"""
        joblog_data = {
            "status": "1",
            "job_id": self.job_id,
            "creator_id": self.creator_id,
            "dept_belong_id": self.dept_belong_id,
        }
        return JobLog.objects.create(**joblog_data).id

    def init_testlog(self):
        """新增用例日志"""
        for case in self.cases:
            testlog_data = {
                "joblog_id": self.joblog_id,
                "testcase_id": case['id'],
                "creator_id": self.creator_id,
                "dept_belong_id": self.dept_belong_id,
            }
            TestLog.objects.create(**testlog_data)

    def update_job(self, *args, **kwargs):
        """更新任务"""
        return Job.objects.filter(id=self.job_id).update(**kwargs)

    def update_joblog(self, *args, **kwargs):
        """更新执行日志"""
        return JobLog.objects.filter(id=self.joblog_id).update(**kwargs)

    def update_testlog(self, case, *args, **kwargs):
        """更新用例日志"""
        return TestLog.objects.filter(joblog=self.joblog_id).filter(testcase=case['id']).update(**kwargs)


class RunJob(Operate):
    def __init__(self, data) -> None:
        super().__init__(data)
        self.data = data

    def get_obj(self, data):
        env = json.loads(data['env'])
        if (data['group'] == '0'):
            obj = Analysis(data=data, **env)
        else:
            obj = Filtering(data=data, **env)
        return obj

    def main(self):
        """任务执行主函数"""
        try:
            i = 0
            percentage = 0
            self.update_job(percentage=percentage, status=status['runing'])
            self.init_testlog()
            total_cases = len(self.cases)
            obj = self.get_obj(self.data)
            for case in self.cases:
                self.update_testlog(case,status=status['runing'] ,startTime=datetime.now())
                case = obj.check(case)
                i += 1
                percentage = (i/total_cases)*100
                self.update_job(percentage=percentage)
                self.update_testlog(
                    case, status=case['status'], actual=case['actual'], detail=case['detail'], endTime=datetime.now())
        except:
            self.update_job(status=status['block'])
            self.update_joblog(status=status['block'])
        self.update_job(status=status['success'])
        self.update_joblog(endTime=datetime.now(), status=status['success'])
