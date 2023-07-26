import traceback
from datetime import datetime
from application.celery import app
from apps.tms.job.utils.core_result import *
from apps.tms.job.utils.core_init import CoreInit
from apps.tms.job.utils.core_test import CoreTest
from apps.tms.models import Job, JobExecution, JobLog

@app.task
def start(job):
    """任务执行"""
    job = Job.objects.filter(id=job).first()
    update_job(job, status=Status.RUNNING, percentage=0,
                    run_time=datetime.now())
    if (job.type == '0'):
        run_manual(job)
    else:
        run_automation(job)

@app.task()
def stop(job):
    """停止执行"""
    job = Job.objects.filter(id=job).first()
    update_job(job, status=Status.STOPPED, finished=datetime.now())
    update_execution(job, status=Status.STOPPED, finished=datetime.now())

@app.task()
def run_manual(job):
    init_execution(job)
    init_execution_cases(job)

@app.task()
def run_automation(job):
    try:
        init_execution(job)
        init_execution_cases(job)
        tester = CoreTest(job)
        testcases = job.tcs.all()
        if (tester):
            i = 0
            # 前置脚本
            tester.run_prescript()
            # 执行用例
            for testcase in testcases:
                i += 1
                run_testcase(tester, job, testcase)
                update_job(job, percentage=(i/len(testcases))*100)
            update_job(job, status=Status.SUCCESS, finished=datetime.now())
            update_execution(job, status=Status.SUCCESS, finished=datetime.now())
            # 后置脚本
            tester.run_postscript()
        else:
            update_job(job, status=Status.FAILED, finished=datetime.now())
            update_execution(job, status=Status.FAILED, finished=datetime.now())
    except Exception as e:
        update_job(job, status=Status.BLOCK, percentage=100,
                        detail=traceback.format_exc(), finished=datetime.now())
        update_execution(job, tatus=Status.BLOCK, finished=datetime.now())

@app.task
def run_testcase(tester:CoreTest, job, testcase):
    status = Status.RUNNING
    try:
        # 清空用例执行日志信息
        tester.detail = ''
        # 更新用例执行状态
        update_execution_case(job, testcase, status=Status.RUNNING,
                            run_time=datetime.now())
        # 支持步骤级自动化执行
        steps = testcase.steps
        for k, v in enumerate(steps):
            step = run_step(tester,v)
            testcase.steps[k] = step
            # 步骤执行完成后，立即更新用例状态
            update_execution_case(job, testcase, steps=steps, detail=tester.detail)
            # 统计失败级阻塞步骤数量
            sfcount = sfcount + \
                1 if (step['result'] ==
                        Result.FAILED) else sfcount
            sbcount = sbcount + \
                1 if (step['result'] ==
                        Result.BLOCK) else sbcount
    except Exception as ex:
        update_execution_case(job, testcase, status=Status.BLOCK, detail=tester.detail + str(ex), finished=datetime.now())
    else:
        status = testcase.status
        status = Status.FAILED if (sfcount > 0) else status
        status = Status.BLOCK if (sbcount > 0) else status
        status = Status.SUCCESS if (
            (sfcount+sbcount) == 0) else status
        update_execution_case(job, testcase, status=status, finished=datetime.now())
    return status

@app.task
def run_step(tester:CoreTest,v):
    return tester.run_step(v)

@app.task
def update_job(job:Job, **kwargs):
    """更新任务"""
    return Job.objects.filter(id=job.id).update(**kwargs)

@app.task
def init_execution(job:Job):
    """初始化任务执行记录"""
    job_execution = JobExecution.objects.create(
        job_id=job.id,
        run_time=datetime.now(),
        status=Status.RUNNING
    )
    return job_execution

@app.task
def init_execution_case(job:Job, testcase):
    job_execution = job.jobexecution_set.all().first()
    joblog_data = [{
        "testcase_id": testcase.id,
        "job_id": job.id,
        "job_execution_id": job_execution.id,
        "product_id": testcase.product_id,
        "module_id": testcase.module_id,
        "number": testcase.number,
        "name": testcase.name,
        "level": testcase.level,
        "type": testcase.type,
        "stage": testcase.stage,
        "isauto": testcase.isauto,
        "precondition": testcase.precondition,
        "steps": testcase.steps,
        "creator_id": job.creator_id,
        "dept_belong_id": job.dept_belong_id,
    }]
    CoreInit().save(JobLog, joblog_data)

@app.task
def init_execution_cases(job:Job):
    testcases = job.tcs.all()
    for testcase in testcases:
        init_execution_case(job=job, testcase=testcase)

@app.task
def update_execution(job:Job, **kwargs):
    """更新任务执行记录"""
    job_execution = job.jobexecution_set.all().first()
    return JobExecution.objects.filter(id=job_execution.id).update(**kwargs)

@app.task
def update_execution_case(job:Job, testcase, **kwargs):
    """更新任务执行用例"""
    job_execution = job.jobexecution_set.all().first()
    return JobLog.objects.filter(job_execution=job_execution.id).filter(testcase=testcase.id).update(**kwargs)