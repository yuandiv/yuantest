import os
import signal
import traceback
import subprocess
from time import sleep
from celery import signals, group, chord
from datetime import datetime
from apps.tms.job.utils.db import *
from apps.tms.job.utils.wrapper import execute_testcase_wrapper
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
        run_task.delay(job_id)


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
        policy = job.policy
        script = job.script
        params = job.params
        plugin = job.plugin
        executor = executor if executor else job.executor
        enabled_nodes = job.enabled_nodes
        job_execution_id = job_execution_id if job_execution_id else job.jobexecution_set.filter(
            job=job_id).first().id
        # 执行用例信息
        all_test_cases = test_cases if test_cases else [
            (test_case.id, []) for test_case in JobLog.objects.filter(job_execution=job_execution_id)]

        # 分配测试用例
        distributions = distribute_cases_to_node(
            enabled_nodes, all_test_cases)

        if plugin:
            # 若存在插件，则按照插件逻辑执行
            local_path = str(plugin)
            remote_path = os.path.join(
                settings.TARGET_SCRIPTS_ROOT, str(job_execution_id)+'.py')

            async_script_results = group(async_script.s(node, local_path, remote_path)
                                         for node, cases in distributions.items()).apply_async()
            while not async_script_results.ready():
                sleep(2)

            testcases_results = group(
                run_testcase.s(node, remote_path, testcase,
                               executor, params, sync_case, policy)
                for node, node_testcases in distributions.items()
                for testcase in node_testcases
            ).apply_async()

            while not testcases_results.ready():
                sleep(2)
                # 统计执行完成的用例个数
                completed = sum(result.ready()
                                for result in testcases_results.results)
                # 更新任务进度
                percentage = (completed/len(all_test_cases))*100
                update_job(job_id, percentage=percentage)
        else:
            # 若不存在插件，则默认按脚本形式执行
            for node, test_cases in distributions.items():
                local_path = os.path.join(
                    settings.SCRIPTS_ROOT, str(job_execution_id))
                remote_path = settings.TARGET_SCRIPTS_ROOT
                selected_testcases = JobLog.objects.filter(id__in=test_cases)
                # 将所选择的测试用例及相关模块对应脚本组装成pytest工程，并将组装好的pytest工程
                build_pytest_project(local_path, selected_testcases, script)
                # 启动各个执行节点的执行程序，开始执行并收集执行进展
                async_script(node, local_path, remote_path)
                execute_step_on_node(os.path.join(settings.TARGET_SCRIPTS_ROOT,
                                                  'main.py'), node[0], node[1])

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
@execute_testcase_wrapper
def run_testcase(node, script=None, testcase=None, executor=None, params={}, sync_case=False, policy='0'):
    step_ids = testcase[1]
    testcase_id = testcase[0]
    update_execution_case(testcase_id, status=Status.RUNNING.value,
                          run_time=datetime.now(), finished=None, executor=executor)
    testcase_obj = get_testcase_object(testcase_id, sync_case)
    if (node and script):
        testcase_steps = testcase_obj.steps
    if (policy == '0'):
        # 并发执行
        execute_steps_concurrent(
            testcase_id, node, script, params, testcase_steps)
    else:
        # 顺序执行
        execute_steps_sequential(
            testcase_id, node, script, params, testcase_steps, step_ids)


@app.task
def run_step(node, script, params, step):
    if (step.get('exp')):
        try:
            step['detail'] = ''
            execute_step_on_node(node, script, params, step)
        except:
            step['result'] = Result.BLOCK.value
            step['detail'] = step['detail'] + traceback.format_exc()
    else:
        step['result'] = Result.BLOCK.value
    return step


def execute_steps_concurrent(testcase_id, node, script, params, steps):
    """并发执行并更新执行结果"""
    steps_tasks = [run_step.s(node, script, params, step)
                   for step in steps]
    callback = process_testcase_results.s(testcase_id, steps)
    chord(steps_tasks)(callback)


def execute_steps_sequential(testcase_id, node, script, params, steps, step_ids):
    """顺序执行并更新执行结果"""
    pass_count, fail_count, block_count = 0, 0, 0
    for i, step in enumerate(steps):
        if not step_ids or str(i+1) in step_ids:
            steps[i] = run_step(
                node, script, params, step)
            # 测试步骤执行完毕后，立即回填执行结果
            step_result = steps[i].get('result')
            pass_count += step_result == Result.PASS.value
            fail_count += step_result == Result.FAIL.value
            block_count += step_result == Result.BLOCK.value
    update_status_based_on_results(
        testcase_id, pass_count, fail_count, block_count)


def update_status_based_on_results(testcase_id, pass_count, fail_count, block_count):
    """根据结果​​计数确定最终状态并更新测试用例"""
    if fail_count+block_count == 0:
        status = Status.SUCCESS.value
        update_execution_case(testcase_id, status=status,
                              finished=datetime.now())
    else:
        if block_count > 0:
            status = Status.BLOCK.value
        else:
            status = Status.SUCCESS.value
            update_execution_case(testcase_id, status=status,
                                  finished=datetime.now(), analysis='0')


@app.task
def async_script(node, local_path, remote_path):
    """使用 rsync 将目录同步复制到远程位置"""
    # 安全地构建命令
    rsync_command = [
        'rsync', '-avz', f'./{local_path}',
        f'{node[1]}@{node[0]}:{remote_path}'
    ]
    # 不使用 shell=True 安全地执行 rsync 命令
    subprocess.run(rsync_command, check=True)


@app.task
def process_testcase_results(steps, testcase_id, testcase_steps):
    # 处理每个步骤的结果
    pass_count, fail_count, block_count = 0, 0, 0
    for step in steps:
        step_index = step.get('id')
        step_result = step.get('result')
        testcase_steps[step_index-1] = step
        pass_count += step_result == Result.PASS.value
        fail_count += step_result == Result.FAIL.value
        block_count += step_result == Result.BLOCK.value
    update_status_based_on_results(
        testcase_id, pass_count, fail_count, block_count)

