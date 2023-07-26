import json
import traceback
from datetime import datetime
from application.celery import app
from apps.tms.job.utils.core_result import *
from apps.tms.job.utils.core_init import CoreInit
from apps.tms.job.utils.core_test import CoreTest
from apps.tms.models import Job, JobExecution, JobLog

@app.task
def start(data):
    """任务执行"""
    job_id = data.get('id')
    job_type = data.get('type')
    update_job(job_id, status=Status.RUNNING, percentage=0,
                    run_time=datetime.now())
    if (job_type == '0'):
        run_manual(data)
    else:
        run_automation(data)

@app.task()
def stop(data):
    """停止执行"""
    job_id = data.get('id')
    update_job(job_id, status=Status.STOPPED, finished=datetime.now())
    job_execution = Job.objects.filter(id=job_id).first().jobexecution_set.all().first()
    update_execution(job_execution.id, status=Status.STOPPED, finished=datetime.now())

@app.task()
def run_manual(data):
    job_id = data.get('id')
    job_execution = init_execution(job_id)
    job = Job.objects.filter(id=job_id).first()
    init_execution_cases(job,job_execution.id)

@app.task()
def run_automation(data):
    try:
        job_id = data.get('id')
        job_execution = init_execution(job_id)
        job = Job.objects.filter(id=job_id).first()
        init_execution_cases(job,job_execution.id)
        tester = CoreTest(data)
        testcases = job.tcs.all()
        if (tester):
            i = 0
            # 前置脚本
            tester.run_prescript()
            # 执行用例
            for testcase in testcases:
                i += 1
                run_testcase(tester, job_execution.id, testcase)
                update_job(job_id, percentage=(i/len(testcases))*100)
            update_job(job_id, status=Status.SUCCESS, finished=datetime.now())
            update_execution(job_execution.id, status=Status.SUCCESS, finished=datetime.now())
            # 后置脚本
            tester.run_postscript()
        else:
            update_job(job_id, status=Status.FAILED, finished=datetime.now())
            update_execution(job_execution.id, status=Status.FAILED, finished=datetime.now())
    except Exception as e:
        update_job(job_id, status=Status.BLOCK, percentage=100,
                        detail=traceback.format_exc(), finished=datetime.now())
        update_execution(job_execution.id, status=Status.BLOCK, finished=datetime.now())

@app.task
def run_testcase(tester:CoreTest, job_execution_id, testcase):
    status = Status.RUNNING
    try:
        # 清空用例执行日志信息
        tester.detail = ''
        # 更新用例执行状态
        update_execution_case(job_execution_id, testcase, status=Status.RUNNING,
                            run_time=datetime.now())
        # 支持步骤级自动化执行
        steps = testcase.steps
        for k, v in enumerate(steps):
            step = run_step.delay(tester,v)
            testcase.steps[k] = step
            # 步骤执行完成后，立即更新用例状态
            update_execution_case(job_execution_id, testcase, steps=steps, detail=tester.detail)
            # 统计失败级阻塞步骤数量
            sfcount = sfcount + \
                1 if (step['result'] ==
                        Result.FAILED) else sfcount
            sbcount = sbcount + \
                1 if (step['result'] ==
                        Result.BLOCK) else sbcount
    except Exception as ex:
        update_execution_case(job_execution_id, testcase, status=Status.BLOCK, detail=tester.detail + str(ex), finished=datetime.now())
    else:
        status = testcase.status
        status = Status.FAILED if (sfcount > 0) else status
        status = Status.BLOCK if (sbcount > 0) else status
        status = Status.SUCCESS if (
            (sfcount+sbcount) == 0) else status
        update_execution_case(job_execution_id, testcase, status=status, finished=datetime.now())
    return status

@app.task
def run_step(tester:CoreTest,v):
    return tester.run_step(v)

@app.task
def update_job(job_id:str, **kwargs):
    """更新任务"""
    return Job.objects.filter(id=job_id).update(**kwargs)

@app.task
def init_execution(job_id:str):
    """初始化任务执行记录"""
    job_execution = JobExecution.objects.create(
        job_id=job_id,
        run_time=datetime.now(),
        status=Status.RUNNING
    )
    return job_execution

@app.task
def init_execution_case(job:Job, job_execution_id:str, testcase:JobLog):
    joblog_data = [{
        "testcase_id": testcase.id,
        "job_id": job.id,
        "job_execution_id": job_execution_id,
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
def init_execution_cases(job:Job,job_execution_id):
    testcases = job.tcs.all()
    for testcase in testcases:
        init_execution_case(job, job_execution_id, testcase)

@app.task
def update_execution(job_execution_id:str, **kwargs):
    """更新任务执行记录"""
    return JobExecution.objects.filter(id=job_execution_id).update(**kwargs)

@app.task
def update_execution_case(job_execution_id:str, testcase, **kwargs):
    """更新任务执行用例"""
    return JobLog.objects.filter(job_execution=job_execution_id).filter(testcase=testcase.id).update(**kwargs)