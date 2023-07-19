# -*- coding: utf-8 -*-

import json
import traceback
from datetime import datetime
from django.conf import settings
from apps.tms.models import Job
from apscheduler import events
from .operate import Operate
from .core_test import CoreTest
from .core_result import *
from ..scheduler.cron import RichCronTigger
from apscheduler.schedulers.background import BackgroundScheduler

class Runner(Operate):
    def __init__(self, data: object) -> None:
        self.job = self.get_instance(data)
        self.sched = BackgroundScheduler(timezone=settings.TIME_ZONE)
        super().__init__(self.job)
        

    def get_instance(self, data):
        data = data[0] if (isinstance(data, list)) else data
        return Job.objects.filter(id__in=data.split(',')).first() if (data) else None

    def init_autotest(self):
        try:
            cron = self.job.cron
            trigger = RichCronTigger.from_crontab(cron) if cron else None
            self.sched.add_job(func=self.run_autotest,
                                   trigger=trigger, id=str(self.job.id))
            self.sched.start()
        except Exception as e:
            self.update_job(status=Status.BLOCK, finished=datetime.now())
            self.update_execution(status=Status.BLOCK, finished=datetime.now())

    def run_autotest(self):
        self.init_testlog()
        tcs = self.job.tcs.all()
        try:
            job = CoreTest(self.job)
            if (job):
                i = 0
                # 前置脚本
                job.run_prescript()

                # 串行执行用例
                for tc in tcs:
                    # 用例步骤失败数
                    sfcount = 0
                    # 用例步骤阻塞数
                    sbcount = 0
                    try:
                        # 清空用例执行日志信息
                        job.tldetail = ''
                        # 更新用例执行状态
                        self.update_testlog(tc, status=Status.RUNNING,
                                            run_time=datetime.now())
                        # 支持步骤级自动化执行
                        steps = tc.steps
                        for k, v in enumerate(steps):
                            step = job.run_step(v)
                            tc.steps[k] = step
                            # 步骤执行完成后，立即更新用例状态
                            self.update_testlog(
                                tc, steps=steps, detail=job.tldetail)
                            # 统计失败级阻塞步骤数量
                            sfcount = sfcount + \
                                1 if (step['result'] ==
                                      Result.FAILED) else sfcount
                            sbcount = sbcount + \
                                1 if (step['result'] ==
                                      Result.BLOCK) else sbcount

                    except Exception as ex:
                        self.update_testlog(
                            tc, status=Status.BLOCK, detail=job.tldetail + str(ex), finished=datetime.now())
                    else:
                        status = tc.status
                        status = Status.FAILED if (sfcount > 0) else status
                        status = Status.BLOCK if (sbcount > 0) else status
                        status = Status.SUCCESS if (
                            (sfcount+sbcount) == 0) else status
                        self.update_testlog(
                            tc, status=status, finished=datetime.now())
                    finally:
                        # 更新任务进度
                        i += 1
                        percentage = (i/len(tcs))*100
                        self.update_job(percentage=percentage)

                self.update_job(status=Status.SUCCESS, finished=datetime.now())
                self.update_execution(status=Status.SUCCESS, finished=datetime.now())
                # 后置脚本
                job.run_postscript()
            else:
                self.update_job(status=Status.FAILED, finished=datetime.now())
                self.update_execution(status=Status.FAILED, finished=datetime.now())
        except Exception as e:
            self.update_job(status=Status.BLOCK, percentage=100,
                            detail=traceback.format_exc(), finished=datetime.now())
            self.update_execution(status=Status.BLOCK, finished=datetime.now())
            self.sched.shutdown()

    def strat(self):
        """任务执行"""
        self.update_job(status=Status.RUNNING, percentage=0,
                        run_time=datetime.now(), finished=None)
        if (self.job.type == '0'):
            self.init_testlog()
        else:
            self.init_autotest()

    def stop(self):
        """停止执行"""
        self.update_job(status=Status.STOPPED, finished=datetime.now())
        self.update_execution(status=Status.STOPPED, finished=datetime.now())
        return True if (self.job.type == '0') else self.sched.shutdown(wait=True)

    def stop_no_wait(self):
        """停止执行，无等待"""
        self.update_job(status=Status.STOPPED, finished=datetime.now())
        self.update_execution(status=Status.STOPPED, finished=datetime.now())
        return True if (self.job.type == '0') else self.sched.shutdown(wait=False)

    def pause(self):
        """暂停执行"""
        return self.sched.pause_job(str(self.job.id))

    def resume(self):
        """恢复执行"""
        return self.sched.resume_job(str(self.job.id))

    def remove(self):
        """删除任务"""
        return self.sched.remove_job(str(self.job.id))

    def remove_all(self):
        """删除所有任务"""
        return self.sched.remove_all_jobs()

    def __exit__(self, exc_type, exc_val, exc_tb):
        return self.sched.shutdown(wait=False)
