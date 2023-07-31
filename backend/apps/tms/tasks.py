import traceback
from datetime import datetime
from application.celery import app
from apps.tms.job.utils.core_result import *
from apps.tms.job.utils.core_init import CoreInit
from apps.tms.job.utils.core_test import CoreTest
from apps.tms.models import Job, JobExecution, JobLog
from celery.signals import *

def start(data):
    """任务执行"""
    job_id = data.get('id')
    job_type = data.get('type')
    update_job(job_id, status=Status.RUNNING, percentage=0,
                    run_time=datetime.now())
    if (job_type == '0'):
        initialization(data)
    else:
        run_automation.delay(data)

def stop(data):
    """停止执行"""
    job_id = data.get('id')
    update_job(job_id, status=Status.STOPPED, finished=datetime.now())
    job_execution = Job.objects.filter(id=job_id).first().jobexecution_set.all().first()
    update_execution(job_execution.id, status=Status.STOPPED, finished=datetime.now())

def initialization(data):
    job_id = data.get('id')
    job_execution = init_execution(job_id)
    job = Job.objects.filter(id=job_id).first()
    init_execution_cases(job,job_execution.id)
    return job,job_execution

@after_task_publish.connect
def task_sent_handler(sender='apps.tms.tasks.run_automation', headers=None, body=None, **kwargs):
    # information about task are located in headers for task messages
    # using the task protocol version 2.
    info = headers if sender in headers else body
    print('after_task_publish for task id {info[id]}'.format(
        info=info,
    ))

@app.task(ignore_result=True)
def run_automation(data):
    try:
        job, job_execution = initialization(data)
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
                update_job(job.id, percentage=(i/len(testcases))*100)
            update_job(job.id, status=Status.SUCCESS, finished=datetime.now())
            update_execution(job_execution.id, status=Status.SUCCESS, finished=datetime.now())
            # 后置脚本
            tester.run_postscript()
        else:
            update_job(job.id, status=Status.FAILED, finished=datetime.now())
            update_execution(job_execution.id, status=Status.FAILED, finished=datetime.now())
    except Exception as e:
        update_job(job.id, status=Status.BLOCK, percentage=100,
                        detail=traceback.format_exc(), finished=datetime.now())
        update_execution(job_execution.id, status=Status.BLOCK, finished=datetime.now())

@app.task(ignore_result=True)
def run_testcase(tester, job_execution_id, testcase): 
    try:
        status = Status.RUNNING
        update_execution_case(job_execution_id, testcase.id, status=Status.RUNNING,
                            run_time=datetime.now())
        total_block, total_failed, total_success = run_steps(tester, job_execution_id, testcase)
        status = Status.FAILED if (total_failed > 0) else status
        status = Status.BLOCK if (total_block > 0) else status
        status = Status.SUCCESS if (
            (total_failed + total_block) == 0) else status
        update_execution_case(job_execution_id, testcase.id, status=status, finished=datetime.now())
    except:
        update_execution_case(job_execution_id, testcase, status=Status.BLOCK, detail=traceback.format_exc(), finished=datetime.now())

# @app.task
def run_steps(tester, job_execution_id, testcase):
    # 支持步骤级自动化执行
    total_block = 0
    total_failed = 0
    total_success = 0
    for k, v in enumerate(testcase.steps):
        testcase.steps[k] = run_step(tester, v)
        total_block = total_block + \
            1 if (testcase.steps[k]['result'] == Result.BLOCK) else total_block
        total_failed = total_failed + \
            1 if (testcase.steps[k]['result'] == Result.FAILED) else total_failed
        total_success = total_success + \
            1 if (testcase.steps[k]['result'] == Result.SUCCESS) else total_success
        # 步骤执行完成后，立即更新用例状态
        update_execution_case(job_execution_id, testcase.id, steps=testcase.steps)
    return total_block, total_failed, total_success

@app.task()
def run_step(tester:CoreTest, v):
    return tester.run_step(v)

@app.task(ignore_result=True)
def update_job(job_id:str, **kwargs):
    """更新任务"""
    return Job.objects.filter(id=job_id).update(**kwargs)

@app.task()
def init_execution(job_id:str):
    """初始化任务执行记录"""
    job_execution = JobExecution.objects.create(
        job_id=job_id,
        run_time=datetime.now(),
        status=Status.RUNNING
    )
    return job_execution

@app.task(ignore_result=True)
def init_execution_case(job:Job, job_execution_id:str, testcase:JobLog):
    joblog_data = [{
        "testcase_id": testcase.id,
        "job_id": job.id,
        "job_execution_id": job_execution_id,
        "product": testcase.product,
        "module": testcase.module,
        "number": testcase.number,
        "name": testcase.name,
        "level": testcase.level,
        "type": testcase.type,
        "stage": testcase.stage,
        "isauto": testcase.isauto,
        "precondition": testcase.precondition,
        "steps": testcase.steps,
        "creator": testcase.creator,
        "dept_belong_id": testcase.dept_belong_id,
    }]
    CoreInit().save(JobLog, joblog_data)

@app.task(ignore_result=True)
def init_execution_cases(job:Job, job_execution_id):
    testcases = job.tcs.all()
    for testcase in testcases:
        init_execution_case(job, job_execution_id, testcase)

@app.task(ignore_result=True)
def update_execution(job_execution_id:str, **kwargs):
    """更新任务执行记录"""
    JobExecution.objects.filter(id=job_execution_id).update(**kwargs)

@app.task(ignore_result=True)
def update_execution_case(job_execution_id:str, testcase_id, **kwargs):
    """更新任务执行用例"""
    JobLog.objects.filter(job_execution=job_execution_id).filter(testcase=testcase_id).update(**kwargs)