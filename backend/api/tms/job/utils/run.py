# -*- coding: utf-8 -*-

import json
from datetime import datetime
from api.tms.job.utils.operate import Operate

status = {
    'norun': '0',
    'runing': '1',
    'success': '2',
    'block': '3',
    'failed': '4',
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
            self.update_job(percentage=percentage, status=status['runing'])
            self.init_testlog()
            total_cases = len(self.cases)
            if (self.data['type'] == '0'):
                pass
            else:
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
            self.update_joblog(endTime=datetime.now(),
                            status=status['success'])
