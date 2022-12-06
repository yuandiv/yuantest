# -*- coding: utf-8 -*-

import uuid
from api.tms.models import Job, JobLog, TestLog


class CoreInit():
    def save(self, obj, data: list):
        object_list = []
        for ele in data:
            m2m_dict = {}
            new_data = {}
            for key, value in ele.items():
                # 判断传的 value 为 list 的多对多进行抽离，使用set 进行更新
                if isinstance(value, list) and key != 'steps':
                    m2m_dict[key] = value
                else:
                    if isinstance(value, uuid.UUID):
                        new_data[key] = str(value)
                    else:
                        new_data[key] = value
            object, _ = obj.objects.get_or_create(
                id=ele.get("id"), defaults=new_data)
            for key, m2m in m2m_dict.items():
                m2m = list(set(m2m))
                if m2m and len(m2m) > 0 and m2m[0]:
                    exec(f"""
if object.{key}:
    values_list = object.{key}.all().values_list('id', flat=True)
    values_list = list(set(list(values_list) + {m2m}))
    object.{key}.set(values_list)
""")
            object_list.append(object)
        return object_list


class Operate(CoreInit):
    def __init__(self, data) -> None:
        self.data = data
        self.joblog_id = self.init_joblog()

    def init_joblog(self):
        """初始化执行日志"""
        joblog_list = [{
            "job_id": self.data.get('id'),
            "product_id": self.data.get('product'),
            "dut_id": self.data.get('dut'),
            "env_id": self.data.get('env'),
            "owner_id": self.data.get('owner'),
            "tcs": [str(ele.get("id")) for ele in self.data.get('tcs')],
            "name":self.data.get('name'),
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
        }]
        return self.save(JobLog, joblog_list)[0].id

    def init_testlog(self):
        """新增用例日志"""
        testlog_list = []
        for case in self.data['tcs']:
            testlog_data = {
                "testcase_id": case.get('id'),
                "joblog_id": self.joblog_id,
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
        """更新任务"""
        return Job.objects.filter(id=self.data.get('id')).update(**kwargs)

    def update_joblog(self, *args, **kwargs):
        """更新执行日志"""
        return JobLog.objects.filter(id=self.joblog_id).update(**kwargs)

    def update_testlog(self, case, *args, **kwargs):
        """更新用例日志"""
        return TestLog.objects.filter(joblog=self.joblog_id).filter(tc=case.get('id')).update(**kwargs)
