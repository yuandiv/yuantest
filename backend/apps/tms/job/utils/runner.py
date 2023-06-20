# -*- coding: utf-8 -*-

import json
import traceback
from datetime import datetime
from .operate import Operate
from .core_test import CoreTest,Status,Result
from ..scheduler.cron import RichCronTigger
from apps.tms.models import Job
from apscheduler.schedulers.background import BackgroundScheduler
from ..scheduler.jobstores import JobExecutionStoreMixin, DefaultMemoryJobStore
from django.conf import settings


class Runner(Operate):
    def __init__(self, data: object) -> None:
        self.__job = self.get_instance(data)
        self.__job_execution = None
        super().__init__(self.__job, self.__job_execution)
        self.__sche = BackgroundScheduler(timezone=settings.TIME_ZONE)
        self.__sche.add_jobstore(DefaultMemoryJobStore(), 'default')
        

    def get_instance(self,data):
        data = data[0] if (isinstance(data, list)) else data
        return Job.objects.filter(id__in=data.split(',')).first() if(data) else None

    def __test(self):
        print('GGGGGGGGGOOOOOOOOOOO')

    def init_testauto(self):
        try:
            cron = self.__job.cron
            trigger = RichCronTigger.from_crontab(cron) if cron else None
            self.__sche.add_job(func=self.__test,
                                 trigger=trigger, id=str(self.__job.id))
            self.__sche.start()
            self.__job_execution = JobExecutionStoreMixin.job_execution
        except Exception as e:
            self.update_job(status=Status.BLOCK, finished=datetime.now())

    def run_job(self):
        tcs = self.__job.tcs.all()
        try:
            job = CoreTest(self.__job)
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
            self.__sche.shutdown()

    def strat(self):
        """任务执行"""
        self.update_job(status=Status.RUNNIG, percentage=0,
                        run_time=datetime.now(), finished=None)
        if (self.__job.type == '0'):
            # 手工任务
            self.init_testlog()
        else:
            # 自动化任务
            self.init_testauto()

    def stop(self):
        """停止执行"""
        self.update_job(status=Status.STOPPED, finished=datetime.now())
        return True if (self.__job.type == '0') else self.__sche.shutdown(wait=False)

    def stop_no_wait(self):
        """停止执行，无等待"""
        return self.__sche.shutdown(wait=False)

    def pause(self):
        """暂停执行"""
        return self.__sche.pause_job(self.__job.id, jobstore=self.__jobstore)

    def resume(self):
        """恢复执行"""
        return self.__sche.resume_job(self.__job.id, jobstore=self.__jobstore)

    def remove(self):
        """删除任务"""
        return self.__sche.remove_job(self.__job.id, jobstore=self.__jobstore)

    def remove_all(self):
        """删除所有任务"""
        return self.__sche.remove_all_jobs()

    def __exit__(self,exc_type,exc_val,exc_tb):
        return self.__sche.shutdown(wait=False)