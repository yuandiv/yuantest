import json
import signal
import traceback
from time import sleep
from celery import signals, group
from datetime import datetime
from collections import defaultdict
from apps.tms.job.db import *
from utils.terminal import Remote

runner = None


def start(job_id):
    """任务执行"""
    update_job(job_id, status=Status.RUNNING.value, percentage=0,
               run_time=datetime.now(), finished=None)
    job_execution = init_execution(job_id)
    if (job_execution.job.type == '1'):
        run_task(job_id)


def stop(job_id):
    """停止执行"""
    update_job(job_id, status=Status.STOPPED.value, finished=datetime.now())
    job_execution = Job.objects.filter(
        id=job_id).first().jobexecution_set.all().first()
    if (job_execution):
        update_execution(job_execution.id,
                         status=Status.STOPPED.value, finished=datetime.now())
        app.control.revoke(job_id, terminate=True, signal=signal.SIGINT)


def retry(job_id, job_execution_id, testcases, sync_case=False, executor=None):
    """任务重试"""
    update_job(job_id, status=Status.RUNNING.value, percentage=0,
               run_time=datetime.now(), finished=None)
    run_task.delay(job_id, job_execution_id,
                   __format_testcases(testcases), sync_case, executor)


@app.task
def run_task(job_id, job_execution_id=None, testcases=None, sync_case=False, executor=None):
    try:
        job = Job.objects.filter(id=job_id).first()
        policy = job.policy
        script = job.script
        params = job.params
        job_execution_id = job_execution_id if job_execution_id else job.jobexecution_set.filter(
            job=job_id).first().id
        testcases = testcases if testcases else [
            (testcase.id, []) for testcase in JobLog.objects.filter(job_execution=job_execution_id)]
        executor = executor if executor else job.executor
        global runner
        runner = __parse_runner(script)
        if (runner):
            runner.params = params
            runner.testcases = testcases
            runner.run_task()
        if (policy == '0'):
            tasks = group(run_testcase.s(script,  testcase, sync_case, executor)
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
                run_testcase(testcase, sync_case, executor)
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
def run_testcase(testcase, sync_case, executor):
    step_ids = testcase[1]
    testcase_id = testcase[0]
    total_pass, total_fail, total_block = 0, 0, 0
    try:
        status = Status.RUNNING.value
        update_execution_case(testcase_id, status=status,
                              run_time=datetime.now(), finished=None, executor=executor)
        testcase_obj = JobLog.objects.filter(id=testcase_id).first()
        testcase_obj = TestCase.objects.filter(
            id=testcase_obj.testcase.id).first() if sync_case else testcase_obj
        testcase_steps = testcase_obj.steps
        runner.run_testcase(testcase)
        for i, step in enumerate(testcase_steps):
            if not step_ids or str(i+1) in step_ids:
                testcase_steps[i] = run_step(step)
                # 步骤执行完成后，立即更新用例
                update_execution_case(testcase_id, steps=testcase_steps)
            step_result = testcase_steps[i].get('result')
            total_pass += step_result == Result.PASS.value
            total_fail += step_result == Result.FAIL.value
            total_block += step_result == Result.BLOCK.value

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
def run_step(step):
    if (step.get('exp')):
        try:
            step['detail'] = ''
            runner.run_step(step)
        except:
            step['result'] = Result.BLOCK.value
            step['detail'] = step['detail'] + traceback.format_exc()
    else:
        step['result'] = Result.BLOCK.value
    return step


def __parse_runner(script):
    runner_dict = dict()
    exec(script, runner_dict)
    Runner = runner_dict.get('Runner')
    return Runner() if (Runner) else None


def __format_testcases(testcases):
    """初始化待执行用例"""
    result_dict = defaultdict(list)
    for testcase in testcases:
        key, *values = testcase.split('_')
        result_dict[key].extend(values)
    return [(key, values) for key, values in result_dict.items()]
