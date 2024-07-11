import os
import ast
import signal
import traceback
import subprocess
from time import sleep
from celery import signals, group, chord
from datetime import datetime
from apps.tms.job.utils.db import *
from apps.tms.job.utils.node import execute_step_on_node
from apps.tms.job.utils.distribute import distribute_cases_to_node, distribute_cases_by_order
from apps.tms.job.utils.project import build_pytest_project
from application import settings


def start(job_id):
    """任务执行"""
    update_job(job_id, status=Status.RUNNING.value, percentage=0,
               run_time=datetime.now(), finished=None)
    job_execution = init_execution(job_id)
    if (job_execution.job.type == '1'):
        run_task.delay(job_id, job_execution.id, [(testcase.id, [
        ]) for testcase in JobLog.objects.filter(job_execution=job_execution.id)])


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
                   distribute_cases_by_order(testcases), sync_case, executor)


@app.task
def run_task(job_id, job_execution_id=None, test_cases=None, sync_case=False, executor=None):
    try:
        job = Job.objects.filter(id=job_id).first()

        # 分配测试用例
        distributions = distribute_cases_to_node(
            job.enabled_nodes, test_cases)

        if not distributions:
            return update_job(job_id, status=Status.BLOCK.value)

        if job.plugin:
            # 若存在插件，则按照插件逻辑执行
            execute_with_plugin(job, job_execution_id, distributions,
                                len(test_cases), executor, sync_case)
        else:
            # 若不存在插件，则默认按脚本形式执行
            execute_without_plugin(job_execution_id, distributions, job.script)
        # 所有任务完成后，更新任务状态和执行状态
        finalize_execution(job_id, job_execution_id)
    except Exception as e:
        update_job(job_id, status=Status.BLOCK.value, percentage=100,
                   detail=traceback.format_exc(), finished=datetime.now())
        if job_execution_id is not None:
            update_execution(job_execution_id,
                             status=Status.BLOCK.value, finished=datetime.now())
        raise  # Re-throw the exception after handling for further logging or debugging


@app.task
def execute_with_plugin(job, job_execution_id, distributions, total_cases, executor, sync_case):
    remote_path = os.path.join(
        settings.TARGET_SCRIPTS_ROOT, str(job_execution_id)+'.py')

    async_script_results = group(async_synchronize_directory.s(node, str(job.plugin), remote_path)
                                 for node, cases in distributions.items()).apply_async()
    while not async_script_results.ready():
        sleep(2)
    executor = executor if executor else job.executor
    testcases_results = group(
        run_testcase.s(node, remote_path, testcase,
                       executor, job.params, sync_case, job.policy)
        for node, node_testcases in distributions.items()
        for testcase in node_testcases
    ).apply_async()

    monitor_and_update_progress(testcases_results, job.id, total_cases)


@app.task
def execute_without_plugin(job_execution_id, distributions, script):
    for node, test_cases in distributions.items():
        local_path = os.path.join(settings.SCRIPTS_ROOT, str(job_execution_id))
        remote_path = settings.TARGET_SCRIPTS_ROOT
        selected_testcases = JobLog.objects.filter(id__in=test_cases)
        build_pytest_project(local_path, selected_testcases, script)
        async_synchronize_directory(node, local_path, remote_path)
        execute_step_on_node(os.path.join(
            remote_path, 'main.py'), node[0], node[1])


@app.task
def run_testcase(node, script=None, testcase=None, executor=None, params={}, sync_case=False, policy='0'):
    execution_case_id = testcase[0]
    try:
        update_execution_case(execution_case_id, status=Status.RUNNING.value,
                              run_time=datetime.now(), finished=None, executor=executor)
        if (node and script):
            teststeps = get_testcase_object(execution_case_id, sync_case).steps
            if (policy == '0'):
                # 并发执行
                execute_steps_concurrent(
                    execution_case_id, node, script, params, teststeps)
            else:
                # 顺序执行
                execute_steps_sequential(
                    execution_case_id, node, script, params, teststeps)
    except Exception as e:
        if testcase:
            update_execution_case(
                execution_case_id, status=Status.BLOCK.value, detail=traceback.format_exc(), finished=datetime.now())
        raise  # Re-raise exception after handling


@app.task
def run_step(execution_case_id, node, script, params, step):
    if 'exp' in step and step.get('exp'):
        try:
            step = execute_step_on_node(
                node, script, params, step)
            step = ast.literal_eval(step)
        except Exception as e:
            step['result'] = Result.BLOCK.value
            if 'detail' not in step:
                step['detail'] = ''
            step['detail'] += str(e) + "\n" + traceback.format_exc()
    else:
        step['result'] = Result.BLOCK.value
        if 'detail' not in step:
            step['detail'] = ''
        step['detail'] += '期望值为空！'
    update_execution_step(execution_case_id, step)


@app.task
def execute_steps_concurrent(execution_case_id, node, script, params, steps):
    """并发执行并更新执行结果"""
    steps_tasks = group(run_step.s(execution_case_id, node, script, params, step)
                   for step in steps).apply_async()
    while not steps_tasks.ready():
        sleep(2)
    update_joblog_status_from_result(execution_case_id)
   # callback = process_testcase_results.s(execution_case_id, steps)
   # chord(steps_tasks)(callback)


@app.task
def execute_steps_sequential(execution_case_id, node, script, params, steps):
    """顺序执行并更新执行结果"""
    for i, step in enumerate(steps):
        run_step(execution_case_id, node, script, params, step)
    update_joblog_status_from_result(execution_case_id)

#@app.task
#def update_status_based_on_results(execution_case_id, pass_count, fail_count, block_count):
#    """根据结果​​计数确定最终状态并更新测试用例"""
#    if fail_count+block_count == 0:
#        status = Status.SUCCESS.value
#        update_execution_case(execution_case_id, status=status,
#                              finished=datetime.now())
#    else:
#        if block_count > 0:
#            status = Status.BLOCK.value
#        else:
#            status = Status.FAILED.value
#        update_execution_case(execution_case_id, status=status,
#                                  finished=datetime.now(), analysis='0')


@app.task
def async_synchronize_directory(node, local_path, remote_path):
    """使用 rsync 将目录同步复制到远程位置"""
    # 安全地构建命令
    rsync_command = [
        'rsync', '-avz', f'./{local_path}',
        f'{node[1]}@{node[0]}:{remote_path}'
    ]
    # 不使用 shell=True 安全地执行 rsync 命令
    subprocess.run(rsync_command, check=True)


@app.task
def monitor_and_update_progress(testcases_results, job_id, total_cases):
    while not testcases_results.ready():
        sleep(2)
        # 统计执行完成的用例个数
        completed = sum(result.ready()
                        for result in testcases_results.results)
        # 更新任务进度
        percentage = (completed/total_cases)*100
        update_job(job_id, percentage=percentage)


#@app.task
#def update_joblog_result(execution_case_id):
#    """根据结果<200b><200b>计数确定最终状态并更新测试用例"""
#    analysis = '1'
#    pass_count, fail_count, block_count = 0, 0, 0
#    joblog = JobLog.objects.select_for_update().filter(id=execution_case_id).first()
#    for step in joblog.steps:
#        result = step.get('result')
#        pass_count += result == Result.PASS.value
#        fail_count += result == Result.FAIL.value
#        block_count += result == Result.BLOCK.value
#    if fail_count + block_count == 0:
#        status = Status.SUCCESS.value
#    else:
#        analysis = '0'
#        if block_count > 0:
#            status = Status.BLOCK.value
#        else:
#            status = Status.FAILED.value
#    joblog.status = status
#    joblog.finished = datetime.now()
#    joblog.analysis = analysis
#    joblog.save()
    #update_execution_case(execution_case_id, status, datetime.now(), analysis)
    
    #update_status_based_on_results(
    #    execution_case_id, pass_count, fail_count, block_count)
