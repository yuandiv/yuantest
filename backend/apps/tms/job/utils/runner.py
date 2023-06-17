# -*- coding: utf-8 -*-

import json
import traceback
from datetime import datetime
from .operate import Operate
from .core_test import CoreTest,Status,Result
from ..scheduler.cron import RichCronTigger
from apps.tms.models import Job
from apscheduler.schedulers.background import BackgroundScheduler
from ..scheduler.jobstores import JobExecutionStoreMixin, DefaultMemoryJobStore, register_events, register_job
from django.conf import settings


class Runner(Operate):
    def __init__(self, data: object) -> None:
        self.__sched = BackgroundScheduler(timezone=settings.TIME_ZONE)
        self.__sched.add_jobstore(DefaultMemoryJobStore(), 'default')
        register_events(self.__sched)
        self.__sched.start()
        self.__jobstore = None
        data = data[0] if (isinstance(data, list)) else data
        if (data):
            self.instance = Job.objects.filter(id__in=data.split(',')).first()

    def run_job(self):
        tcs = self.instance.tcs.all()
        try:
            job = CoreTest(self.instance)
            job.run_script()
            if (job):
                i = 0
                for tc in tcs:
                    # 用例步骤失败数
                    sfcount = 0
                    # 用例步骤阻塞数
                    sbcount = 0     
                    try:
                        # 清空用例执行日志信息
                        job.CASELOG = ''
                        # 更新用例执行状态
                        self.update_log(tc, status=Status.SUCCESS,
                                        run_time=datetime.now())
                        # 支持步骤级自动化执行
                        steps=tc.steps
                        for k,v in enumerate(steps):
                            step = job.run_step(v)
                            tc.steps[k]=step
                            # 步骤执行完成后，立即更新用例状态
                            self.update_log(tc,steps=steps,detail=job.CASELOG)
                            # 统计失败级阻塞步骤数量
                            sfcount = sfcount + 1 if(step['result'] == Result.FAILED) else sfcount
                            sbcount = sbcount + 1 if(step['result'] == Result.BLOCK) else sbcount
                        
                    except Exception as ex:
                        self.update_log(tc,status=Status.BLOCK,detail=job.CASELOG + str(ex),finished=datetime.now())
                    else:
                        status = tc.status
                        status = Status.FAILED if(sfcount>0) else status
                        status = Status.BLOCK if(sbcount>0) else status
                        status = Status.SUCCESS if((sfcount+sbcount)==0) else status
                        self.update_log(tc, status=status, finished=datetime.now())
                    finally:
                        # 更新任务进度
                        i += 1
                        percentage = (i/len(tcs))*100
                        self.update_job(percentage=percentage)
                    
                self.update_job(status=Status.SUCCESS, finished=datetime.now())
            else:
                self.update_job(status=Status.FAILED,finished=datetime.now())
        except Exception as e:
            self.update_job(status=Status.BLOCK,percentage=100,detail=traceback.format_exc(), finished=datetime.now())
            self.__sched.shutdown()

    def autotest(self):
        try:
            cron = self.instance.cron
            trigger = RichCronTigger.from_crontab(cron) if cron else None
            JobExecutionStoreMixin.instance = self.instance
            self.__sched.add_job(func=self.run_job,
                                 trigger=trigger, id=str(self.instance.id))
        except Exception as e:
            self.update_job(status=Status.BLOCK, finished=datetime.now())

    def strat(self):
        """任务执行"""
        self.update_job(status=Status.RUNNIG, percentage=0,
                        run_time=datetime.now(), finished=None)
        if (self.instance.type == '0'):
            # 手工任务
            self.init_log()
        else:
            # 自动化任务
            self.autotest()

    def stop(self):
        """停止执行"""
        if (self.instance.type == '0'):
            self.update_job(status=Status.STOPPED, finished=datetime.now())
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

    def __exit__(self,exc_type,exc_val,exc_tb):
        return self.__sched.shutdown(wait=False)