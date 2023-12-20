import json
import signal
import traceback
from time import sleep
from celery import signals, group
from datetime import datetime
from collections import defaultdict
from application.celery import app
from apps.tms.job.utils.core_result import *
from apps.tms.job.utils.core_init import CoreInit
from apps.tms.job.utils.core_test import *
from apps.tms.models import Job, JobExecution, JobLog, TestCase
from celery.utils.log import get_task_logger

logger = get_task_logger(__name__)


def start(job_id):
    """任务执行"""
    update_job(job_id, status=Status.RUNNING.value, percentage=0,
               run_time=datetime.now(), finished=None)
    job_execution = init_execution(job_id)
    if (job_execution.job.type == '1'):
        run_task.delay(
            job_id, None, [(testcase.id, []) for testcase in JobLog.objects.filter(job_execution=job_execution.id)])


def retry(job_id, job_execution_id, testcases, sync_case=False, executor=None):
    """任务重试"""
    update_job(job_id, status=Status.RUNNING.value, percentage=0,
               run_time=datetime.now(), finished=None)
    run_task.delay(job_id, job_execution_id,
                   init_testcases(testcases), sync_case, executor)


def init_testcases(testcases):
    """初始化待执行用例"""
    result_dict = defaultdict(list)
    for testcase in testcases:
        key, *values = testcase.split('_')
        result_dict[key].extend(values)
    return [(key, values) for key, values in result_dict.items()]


def stop(job_id):
    """停止执行"""
    update_job(job_id, status=Status.STOPPED.value, finished=datetime.now())
    job_execution = Job.objects.filter(
        id=job_id).first().jobexecution_set.all().first()
    if (job_execution):
        update_execution(job_execution.id,
                         status=Status.STOPPED.value, finished=datetime.now())
        app.control.revoke(job_id, terminate=True, signal=signal.SIGINT)


@app.task
def run_task(job_id, job_execution_id=None, testcases=None, sync_case=False, executor=None):
    try:
        job = Job.objects.filter(id=job_id).first()
        job_scene = job.scene
        job_policy = job.policy
        job_params = job.params
        job_execution_id = job_execution_id if job_execution_id else job.jobexecution_set.filter(
            job=job_id).first().id
        executor = executor if executor else job.executor
        # 执行用例
        if (job_policy == '0'):
            tasks = group(run_testcase.s(str(job_execution_id), job_scene, job_params, testcase, sync_case, executor)
                          for testcase in testcases).apply_async()

            while not tasks.ready():
                sleep(2)
                # 统计执行完成的用例个数
                completed = sum(result.ready() for result in tasks.results)
                # 更新任务进度
                percentage = (completed/len(testcases))*100
                update_job(job_id, percentage=percentage)
        else:
            for i, testcase in enumerate(testcases):
                run_testcase(str(job_execution_id), job_scene, job_params,
                             testcase, sync_case, executor)
                percentage = (i + 1) / len(testcases) * 100
                update_job(job_id, percentage=percentage)

        # 所有任务完成后，更新任务状态和执行状态
        update_job(job_id, status=Status.SUCCESS.value,
                   finished=datetime.now())
        update_execution(job_execution_id,
                         status=Status.SUCCESS.value, finished=datetime.now())

    except Exception as e:
        # 如果出现错误，更新任务状态为BLOCK，并记录错误详情
        update_job(job_id, status=Status.BLOCK.value, percentage=100,
                   detail=traceback.format_exc(), finished=datetime.now())
        update_execution(job_execution_id,
                         status=Status.BLOCK.value, finished=datetime.now())


@app.task
def run_testcase(job_execution_id, scene, params, testcase, sync_case, executor):
    try:
        testcase_id = testcase[0]
        status = Status.RUNNING.value
        update_execution_case(testcase_id, status=status,
                              run_time=datetime.now(), finished=None, executor=executor)
        total_pass, total_fail, total_block = run_steps(job_execution_id,
                                                        scene, params, testcase, sync_case)
        status = Status.FAILED.value if (total_fail > 0) else status
        status = Status.BLOCK.value if (total_block > 0) else status
        status = Status.SUCCESS.value if (
            (total_fail + total_block) == 0) else status
        if (status == Status.SUCCESS.value):
            update_execution_case(
                testcase_id, status=status, finished=datetime.now())
        else:
            update_execution_case(testcase_id, status=status,
                                  finished=datetime.now(), analysis='0')
    except:
        update_execution_case(testcase_id, status=Status.BLOCK.value,
                              detail=traceback.format_exc(), finished=datetime.now())


@app.task
def run_steps(job_execution_id, scene, params, testcase, sync_case):
    # 支持步骤级自动化执行
    step_ids = testcase[1]
    testcase_id = testcase[0]
    total_pass, total_fail, total_block = 0, 0, 0
    logger = get_task_logger(f'{__name__}.{job_execution_id}')
    remote_params = jsonpath(params, '$..dut')[0]
    remote_params['logger'] = logger
    dut = Remote(**remote_params)
    testcase_obj = JobLog.objects.filter(id=testcase_id).first()
    testcase_obj = TestCase.objects.filter(
        id=testcase_obj.testcase.id).first() if sync_case else testcase_obj
    testcase_steps = testcase_obj.steps
    for k, v in enumerate(testcase_steps):
        if not step_ids or str(k+1) in step_ids:
            testcase_steps[k] = run_step(scene, dut, params, v)
            # 步骤执行完成后，立即更新用例
            update_execution_case(testcase_id, steps=testcase_steps)
        step_result = testcase_steps[k].get('result')
        total_pass += step_result == Result.PASS.value
        total_fail += step_result == Result.FAIL.value
        total_block += step_result == Result.BLOCK.value
    dut.close()
    return total_pass, total_fail, total_block


@app.task(ignore_result=True)
def init_execution(job_id: str, job_execution_id=None, testcases=None):
    """初始化任务执行记录"""
    job = Job.objects.filter(id=job_id).first()
    job_execution, created = JobExecution.objects.get_or_create(
        id=job_execution_id,
        defaults={
            "name": job.name,
            "job_id": job_id,
            "run_time": datetime.now(),
            "status": Status.RUNNING.value
        }
    )
    testcases = testcases if testcases else job.tcs.all()
    for testcase in testcases:
        init_execution_case(job, job_execution.id, testcase)
    return job_execution


@app.task(ignore_result=True)
def init_execution_case(job: Job, job_execution_id: str, testcase: TestCase):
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
def update_job(job_id: str, **kwargs):
    """更新任务"""
    return Job.objects.filter(id=job_id).update(**kwargs)


@app.task(ignore_result=True)
def update_execution(job_execution_id: str, **kwargs):
    """更新任务执行记录"""
    JobExecution.objects.filter(id=job_execution_id).update(**kwargs)


@app.task(ignore_result=True)
def update_execution_case(testcase_id, **kwargs):
    """更新任务执行用例"""
    JobLog.objects.filter(id=testcase_id).update(**kwargs)
