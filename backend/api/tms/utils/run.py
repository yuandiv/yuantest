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

        self.init_log()
        if (self.data.get('type') == '0'):
            pass
        else:
            env = self.data.get('env')
            dut = self.data.get('dut')
            cron = self.data.get('cronExpression')
            params = self.data.get('params')
            script = self.data.get('script')

            try:
                i = 0
                percentage = 0
                all_cases = self.data.get('tcs')
                total = len(all_cases)
                status = Status.RUNING
                obj = CoreTest(env=env, dut=dut, cron=cron,
                               params=params, script=script)
                if (obj):
                    for case in all_cases:
                        try:
                            # 更新用例执行状态
                            self.update_log(case, status=Status.RUNING,
                                            startTime=datetime.now())
                            case = obj.main(case)
                            # 更新任务进度
                            i += 1
                            percentage = (i/total)*100
                            self.update_job(percentage=percentage)
                        finally:
                            self.update_log(case,
                                            status=case['status'], detail=case['detail'], endTime=datetime.now())
                else:
                    status = Status.FAILED
            except:
                status = Status.BLOCK
            else:
                status = Status.SUCCESS
            finally:
                self.update_job(status=status, endTime=datetime.now())
