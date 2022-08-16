# -*- coding: utf-8 -*-
from datetime import datetime
import json
from unittest import result
from api.ptms.models import Job, JobLog, TestLog
from api.ptms.job.product import Analysis,Filtering

err_type = {
    'expect_err': 'EXPECT ERROR',
    'actual_err': 'LOG ERROR',
    'file_err': 'FILE ERROR',
    'pcap_err': 'PCAP ERROR',
    'rule_err': 'RULE ERROR',
    'type_err': 'TYPE ERROR',
    'value_err': 'VALUE ERROR',
    'exception': 'EXCEPTION OCCURS'
}

status = {
    'norun':'0',
    'runing':'1',
    'success':'2',
    'blcok':'3',
    'failed':'4',
} 

results = {
    'success':'0',
    'failed':'1'
}

def flatten(items: list):
    """yield items from any nested iterable"""
    for x in items:
        if isinstance(x, list):
            yield from flatten(x)
        else:
            yield x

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
            progress = 0
            self.update_job(progress=progress,status=status['runing'])
            self.init_testlog()
            total_cases = len(self.cases)
            obj = self.get_obj(self.data)
            for case in self.cases:
                self.update_testlog(startTime=datetime.now())
                case = obj.check(case)
                i += 1
                progress = (i/total_cases)*100
                self.update_job(progress=progress)
                self.update_testlog(case,status=case['status'],actual=case['actual'],detail=case['detail'],endTime=datetime.now())
        except:
            self.update_job(status=status['blcok'])
            self.update_joblog(status=status['blcok'])
        self.update_job(status=status['success'])
        self.update_joblog(endTime=datetime.now(),status=status['success'])