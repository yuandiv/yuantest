# -*- coding: utf-8 -*-

import json
from datetime import datetime
from .operate import Operate
from .status import Status
from .core_test import CoreTest
from .cron import RichCronTigger
from apps.tms.models import Job
from apscheduler.schedulers.background import BackgroundScheduler
from .jobstores import JobExecutionStoreMixin, DefaultMemoryJobStore, register_events, register_job
from django.conf import settings


class Runner(Operate):
    def __init__(self, data: object) -> None:
        self.__sched = BackgroundScheduler(timezone=settings.TIME_ZONE)
        self.__sched.add_jobstore(DefaultMemoryJobStore(), 'default')
        register_events(self.__sched)
        self.__sched.start()
        self.__jobstore = None
        if (isinstance(data, list)):
            data = data[0]
        if (data):
            self.instance = Job.objects.filter(id__in=data.split(',')).first()
            super().__init__(self.instance)

    def autotest(self):
        tcs = self.instance.tcs.all()
        try:
            obj = CoreTest(self.instance)
            if (obj):
                i = 0
                for tc in tcs:
                    case_status = Status.RUNING
                    try:
                        # 更新用例执行状态
                        self.update_log(tc, status=case_status,
                                        run_time=datetime.now())
                        tc = obj.main(tc)
                        # 更新任务进度
                        i += 1
                        percentage = (i/len(tcs))*100
                        self.update_job(percentage=percentage)
                    finally:
                        self.update_log(tc,
                                        status=tc.status, finished=datetime.now())
            else:
                status = Status.FAILED
        except Exception as e:
            status = Status.BLOCK
            print(e)
            self.__sched.shutdown()
        else:
            status = Status.SUCCESS
        finally:
            self.update_job(status=status, finished=datetime.now())

    def strat(self):
        """任务执行"""
        self.update_job(status=Status.RUNING, percentage=0,
                        run_time=datetime.now(), finished=None)
        if (self.instance.type == '0'):
            self.init_log()
        else:
            cron = self.instance.cron
            trigger = RichCronTigger.from_crontab(cron) if cron else None
            JobExecutionStoreMixin.instance = self.instance
            self.__sched.add_job(func=self.autotest,
                                 trigger=trigger, id=str(self.instance.id))

    def stop(self):
        """停止执行"""
        if (self.instance.type == '0'):
            self.update_job(status=Status.CLOSED, finished=datetime.now())
        else:
            return self.__sched.shutdown(wait=True)

    def stop_no_wait(self):
        """停止执行，无等待"""
        return self.__sched.shutdown(wait=False)

    def pause(self):
        """暂停执行"""
        return self.__sched.pause_job(self.instance.id, jobstore=self.__jobstore)

    def resume(self):
        """恢复执行"""
        return self.__sched.resume_job(self.instance.id, jobstore=self.__jobstore)

    def remove(self):
        """暂停执行"""
        return self.__sched.remove_job(self.instance.id, jobstore=self.__jobstore)

    def remove_all(self):
        """暂停执行"""
        return self.__sched.remove_all_jobs()
