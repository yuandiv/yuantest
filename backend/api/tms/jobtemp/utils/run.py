# -*- coding: utf-8 -*-

import json
from datetime import datetime
from api.tms.jobtemp.utils.operate import Operate

status = {
    'norun': '0',
    'init': '1',
    'runing': '2',
    'success': '3',
    'failed': '4',
    'block': '5'
}


class RunJob(Operate):
    def __init__(self, data) -> None:
        super().__init__(data)
        self.data = data

    def main(self):
        """任务执行主函数"""

        try:
            i = 0
            percentage = 0
            # 初始化任务执行日志
            self.init_testlog()
            if (self.data['type'] == '0'):
                pass
            else:
                cases = self.data['tcs']
                total = len(cases)
                for case in cases:
                    self.update_testlog(
                        case, status=status['runing'], startTime=datetime.now())
                    # case = obj.check(case)
                    i += 1
                    percentage = (i/total)*100
                    self.update_testlog(
                        case, status=case['status'], actual=case['actual'], detail=case['detail'], endTime=datetime.now())
                    self.update_job(percentage=percentage,
                                    status=status['success'], endTime=datetime.now())
        except:
            self.update_job(status=status['block'])
