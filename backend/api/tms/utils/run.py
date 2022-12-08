# -*- coding: utf-8 -*-

import json
from datetime import datetime
from api.tms.utils.operate import Operate
from api.tms.utils.status import Status
from api.tms.utils.core_test import CoreTest


class Run(Operate):
    def __init__(self, data: object, type: str = 'job') -> None:
        self.__job = None if type == 'jobtemp' else data.get('id')
        super().__init__(data, self.__job)

    def main(self):
        """任务执行主函数"""

        try:
            i = 0
            percentage = 0
            # 初始化任务执行日志
            self.init_testlog()
            if (self.data.get('type') == '0'):
                pass
            else:
                cases = self.data.get('tcs')
                total = len(cases)
                obj = CoreTest()
                for case in cases:
                    self.update_testlog(
                        case, status=Status.RUNING, startTime=datetime.now())
                    case = obj.check(case)
                    i += 1
                    percentage = (i/total)*100
                    self.update_testlog(
                        case, status=case['status'], actual=case['actual'], detail=case['detail'], endTime=datetime.now())
                    self.update_job(percentage=percentage,
                                    status=Status.SUCCESS, endTime=datetime.now())
        except:
            self.update_job(status=Status.BLOCK)
