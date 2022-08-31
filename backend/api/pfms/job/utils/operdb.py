# -*- coding: utf-8 -*-

from api.pfms.models import PFJob, PFJobLog, PFTestLog, ProtocolField


class OperaDB():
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
        return PFJobLog.objects.create(**joblog_data).id

    def init_testlog(self):
        """新增用例日志"""
        for case in self.cases:
            testlog_data = {
                "joblog_id": self.joblog_id,
                "testcase_id": case['id'],
                "creator_id": self.creator_id,
                "dept_belong_id": self.dept_belong_id,
            }
            PFTestLog.objects.create(**testlog_data)

    def update_job(self, *args, **kwargs):
        """更新任务"""
        return PFJob.objects.filter(id=self.job_id).update(**kwargs)

    def update_joblog(self, *args, **kwargs):
        """更新执行日志"""
        return PFJobLog.objects.filter(id=self.joblog_id).update(**kwargs)

    def update_testlog(self, case, *args, **kwargs):
        """更新用例日志"""
        return PFTestLog.objects.filter(joblog=self.joblog_id).filter(testcase=case['id']).update(**kwargs)
   
def get_field_type(case, *args, **kwargs):
        """获取字段类型"""
        return ProtocolField.objects.filter(id=case['field']).values_list('type',flat=True)
