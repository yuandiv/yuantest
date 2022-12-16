# -*- coding: utf-8 -*-

import json
from datetime import datetime
from .operate import Operate
from .status import Status
from .core_test import CoreTest
from .cron import RichCronTigger
from apscheduler.schedulers.background import BackgroundScheduler
from django.conf import settings

scheduler = BackgroundScheduler(timezone=settings.TIME_ZONE)
scheduler.start()


class Runner(Operate):
    def __init__(self, data: object, type: str = 'job') -> None:
        self.__job = None if type == 'jobtemp' else data.get('id')
        self.__jobstore = None
        super().__init__(data, self.__job)

    def autotest(self):
        env = self.data.get('env')
        dut = self.data.get('dut')
        cron = self.data.get('cron')
        params = self.data.get('params')
        script = self.data.get('script')
        cases = self.data.get('tcs')
        try:
            i = 0
            percentage = 0
            total = len(cases)
            status = Status.RUNING
            obj = CoreTest(env=env, dut=dut, cron=cron,
                           params=params, script=script)
            if (obj):
                for case in cases:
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

    def strat(self):
        """任务执行"""

        self.init_log()
        if (self.data.get('type') == '0'):
            pass
        else:
            id = self.data.get('id')
            cron = self.data.get('cron')
            trigger = RichCronTigger.from_crontab(cron)
            scheduler.add_job(
                func=self.autotest, trigger=trigger, id=id)

    def stop(self):
        """暂停执行"""
        return scheduler.remove_job(self.__job, jobstore=self.__jobstore)

    def stop_all(self):
        """暂停执行"""
        return scheduler.remove_all_jobs()

    def pause(self):
        """暂停执行"""
        return scheduler.pause_job(self.__job, jobstore=self.__jobstore)

    def resume(self):
        """恢复执行"""
        return scheduler.resume_job(self.__job, jobstore=self.__jobstore)
