# -*- coding: utf-8 -*-

import json
from datetime import datetime
from .operate import Operate
from .status import Status
from .core_test import CoreTest
from .cron import RichCronTigger
from apscheduler.schedulers.background import BackgroundScheduler
from .jobstores import JobExecutionStoreMixin, DefaultMemoryJobStore, register_events, register_job
from django.conf import settings

scheduler = BackgroundScheduler(timezone=settings.TIME_ZONE)
scheduler.add_jobstore(DefaultMemoryJobStore(), 'default')
register_events(scheduler)
scheduler.start()


class Runner(Operate, JobExecutionStoreMixin):
    def __init__(self, data: object, type: str = 'job') -> None:
        self.__job = None if type == 'jobtemp' else data.get('id')
        self.__jobstore = None
        super().__init__(data, self.__job)

    def autotest(self):
        cases = self.data.get('tcs')
        try:
            i = 0
            percentage = 0
            self.update_job(status=Status.RUNING)
            obj = CoreTest(self.data)
            if (obj):
                for case in cases:
                    case_status = Status.RUNING
                    try:
                        # 更新用例执行状态
                        self.update_log(case, status=case_status,
                                        startTime=datetime.now())
                        case = obj.main(case)
                        # 更新任务进度
                        i += 1
                        percentage = (i/len(cases))*100
                        self.update_job(percentage=percentage)
                    finally:
                        self.update_log(case,
                                        status=case['status'], endTime=datetime.now())
            else:
                status = Status.FAILED
        except Exception as e:
            status = Status.BLOCK
            print(e)
            scheduler.shutdown()
        else:
            status = Status.SUCCESS
        finally:
            self.update_job(status=status, endTime=datetime.now())

    def strat(self):
        """任务执行"""
        id = self.data.get('id')
        if (self.data.get('type') == '1'):
            id = self.data.get('id')
            cron = self.data.get('cron')
            if (cron):
                trigger = RichCronTigger.from_crontab(cron)
            else:
                trigger = None
            a = scheduler.add_job(
                func=self.autotest, trigger=trigger, id=id)
        self.init_log(self.job_execution)

    def remove(self):
        """暂停执行"""
        return scheduler.remove_job(self.__job, jobstore=self.__jobstore)

    def remove_all(self):
        """暂停执行"""
        return scheduler.remove_all_jobs()

    def stop(self):
        """暂停执行"""
        return scheduler.shutdown(wait=True)

    def stop_no_wait(self):
        """暂停执行"""
        return scheduler.shutdown(wait=False)

    def pause(self):
        """暂停执行"""
        return scheduler.pause_job(self.__job, jobstore=self.__jobstore)

    def resume(self):
        """恢复执行"""
        return scheduler.resume_job(self.__job, jobstore=self.__jobstore)
