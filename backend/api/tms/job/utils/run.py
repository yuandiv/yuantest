# -*- coding: utf-8 -*-

import json
from datetime import datetime
from api.tms.job.utils.product import Analysis, Filtering, status
from api.tms.job.utils.operdb import OperaDB


class RunJob(OperaDB):
    def __init__(self, data) -> None:
        super().__init__(data)
        self.data = data

    # def get_obj(self, data):
    #     env = json.loads(data['env'])
    #     if (data['group'] == '0'):
    #         obj = Analysis(data=data, **env)
    #     else:
    #         obj = Filtering(data=data, **env)
    #     return obj

    def main(self):
        """任务执行主函数"""
        try:
            i = 0
            percentage = 0
            self.update_job(percentage=percentage, status=status['runing'])
            self.init_testlog()
            total_cases = len(self.cases)
            # obj = self.get_obj(self.data)
            for case in self.cases:
                self.update_testlog(
                    case, status=status['runing'], startTime=datetime.now())
                # case = obj.check(case)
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
