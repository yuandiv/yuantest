import signal
import traceback
from celery import signals
from datetime import datetime
from application.celery import app
from apps.tms.job.utils.core_result import *
from apps.tms.job.utils.core_init import CoreInit
from apps.tms.job.utils.core_test import CoreTest
from apps.tms.models import Job, JobExecution, JobLog
from apps.tms.job.serializers import JobSerializer


def start(id):
    """任务执行"""
    job_obj = Job.objects.filter(id=id).first()
    update_job(id, status=Status.RUNNING.value, percentage=0,
                    run_time=datetime.now())
    if (job_obj.type == '0'):
        initialization(id)
    else:
        run_automation.delay(id)

def stop(id):
    """停止执行"""
    update_job(id, status=Status.STOPPED.value, finished=datetime.now())
    job_execution = Job.objects.filter(id=id).first().jobexecution_set.all().first()
    if(job_execution):
        update_execution(job_execution.id, status=Status.STOPPED.value, finished=datetime.now())
        app.control.revoke(id, terminate=True, signal=signal.SIGINT)

def initialization(job_id, job_execution_id=None):
    job_execution_id = init_execution(job_id, job_execution_id).id
    job = Job.objects.filter(id=job_id).first()
    init_execution_cases(job,job_execution_id)

@app.task(ignore_result=True)
def run_automation(job_id):
    try:   
        job_obj = Job.objects.filter(id=job_id).first()
        job_dict = JobSerializer(job_obj).data
        job_execution_id = job_dict.get('job_execution')
        tester = CoreTest(job_dict)
        if (tester):
            i = 0
            # 前置脚本
            tester.run_prescript()
            testcases = job_obj.tcs.all()
            # 执行用例
            for testcase in testcases:
                i += 1
                run_testcase(tester, job_execution_id, testcase)
                update_job(job_id, percentage=(i/len(testcases))*100)
            update_job(job_id, status=Status.SUCCESS.value, finished=datetime.now())
            update_execution(job_execution_id, status=Status.SUCCESS.value, finished=datetime.now())
            # 后置脚本
            tester.run_postscript()
        else:
            update_job(job_id, status=Status.FAILED.value, finished=datetime.now())
            update_execution(job_execution_id, status=Status.FAILED.value, finished=datetime.now())
    except Exception as e:
        update_job(job_id, status=Status.BLOCK.value, percentage=100,
                        detail=traceback.format_exc(), finished=datetime.now())
        update_execution(job_execution_id, status=Status.BLOCK.value, finished=datetime.now())

@app.task(ignore_result=True)
def run_testcase(tester, job_execution_id, testcase): 
    try:
        status = Status.RUNNING.value
        update_execution_case(job_execution_id, testcase.id, status=Status.RUNNING.value,
                            run_time=datetime.now())
        total_block, total_fail, total_pass = run_steps(tester, job_execution_id, testcase)
        status = Status.FAILED.value if (total_fail > 0) else status
        status = Status.BLOCK.value if (total_block > 0) else status
        status = Status.SUCCESS.value if (
            (total_fail + total_block) == 0) else status
        update_execution_case(job_execution_id, testcase.id, status=status, finished=datetime.now())
    except:
        update_execution_case(job_execution_id, testcase, status=Status.BLOCK.value, detail=traceback.format_exc(), finished=datetime.now())

# @app.task
def run_steps(tester, job_execution_id, testcase):
    # 支持步骤级自动化执行
    total_block = 0
    total_fail = 0
    total_pass = 0
    for k, v in enumerate(testcase.steps):
        testcase.steps[k] = run_step(tester, v)
        total_block = total_block + \
            1 if (testcase.steps[k]['result'] == Result.BLOCK.value) else total_block
        total_fail = total_fail + \
            1 if (testcase.steps[k]['result'] == Result.FAIL.value) else total_fail
        total_pass = total_pass + \
            1 if (testcase.steps[k]['result'] == Result.PASS.value) else total_pass
        # 步骤执行完成后，立即更新用例状态
        update_execution_case(job_execution_id, testcase.id, steps=testcase.steps)
    return total_block, total_fail, total_pass

@app.task()
def run_step(tester:CoreTest, v):
    return tester.run_step(v)

@app.task(ignore_result=True)
def update_job(job_id:str, **kwargs):
    """更新任务"""
    return Job.objects.filter(id=job_id).update(**kwargs)

@app.task()
def init_execution(job_id:str, job_execution_id=None):
    """初始化任务执行记录"""
    job_execution = JobExecution.objects.create(
        id=job_execution_id,
        job_id=job_id,
        run_time=datetime.now(),
        status=Status.RUNNING.value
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
        "executor":job.executor,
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


@signals.before_task_publish.connect
def before_task_publish_handler(sender=None, body=None, headers=None, **kwargs):
    if 'apps.tms.tasks.run_automation' in sender:
        job_id = body[0][0]
        job_execution_id = headers['id']
        initialization(job_id, job_execution_id)