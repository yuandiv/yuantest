import os
import json
import signal
import traceback
import subprocess
from time import sleep
from celery import signals, group, chord, chain
from datetime import datetime
from collections import defaultdict
from apps.tms.job.db import *
from application import settings


def handle_execute_testcase_errors(task_func):
    """ Decorator to handle errors and update task status appropriately. """
    def wrapper(*args, **kwargs):
        try:
            return task_func(*args, **kwargs)
        except Exception as e:
            testcase = kwargs.get('testcase', None)
            if testcase:
                update_execution_case(testcase[0], status=Status.BLOCK.value,
                                      detail=traceback.format_exc(), finished=datetime.now())
            raise  # Re-raise exception after handling
    return wrapper


def handle_execute_commnad_remotely(func):
    """ 装饰器用于执行远程命令并捕捉异常 """
    def wrapper(*args, **kwargs):
        try:
            return func(*args, **kwargs)
        except Exception as e:
            # 可以根据实际需求记录日志或者更新测试结果状态等
            print(f"Error during remote execution: {str(e)}")
            return None
    return wrapper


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
                   _format_testcases(testcases), sync_case, executor)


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
        distributions = _distribute_test_cases_to_node(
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
                # 将所选择的测试用例及相关模块对应脚本组装成pytest工程，并将组装好的pytest工程
                wirte_pytest_project(local_path, test_cases, script)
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
@handle_execute_testcase_errors
def run_testcase(node, script=None, testcase=None, executor=None, params={}, sync_case=False, policy='0'):
    step_ids = testcase[1]
    testcase_id = testcase[0]

    status = Status.RUNNING.value
    update_execution_case(testcase_id, status=status,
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
    """ Execute steps concurrently using Celery chord. """
    steps_tasks = [run_step.s(node, script, params, step)
                   for step in steps]
    callback = process_testcase_results.s(testcase_id, steps)
    chord(steps_tasks)(callback)


def execute_steps_sequential(testcase_id, node, script, params, steps, step_ids):
    """ Execute steps chronological. """
    # 顺序执行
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
    """ Determine final status from result counts and update the testcase. """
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


@handle_execute_commnad_remotely
def execute_command_on_node(node, command):
    ssh_command = f'ssh {node[1]}@{node[0]} "{command}"'
    subprocess.run(ssh_command, shell=True, check=True)


def execute_step_on_node(node, script, params=None, step=None):
    # 启动执行节点的执行程序，开始执行并收集执行进展
    command = f'python3 {script} {params} {step}'
    execute_command_on_node(node, command)


@app.task
def async_script(node, local_path, remote_path):
    """Synchronously copies a directory to a remote location using rsync."""
    # Construct the command safely
    rsync_command = [
        'rsync', '-avz', f'./{local_path}',
        f'{node[1]}@{node[0]}:{remote_path}'
    ]
    # Execute the rsync command securely without using shell=True
    subprocess.run(rsync_command, check=True)


def get_testcase_object(testcase_id, sync_case):
    """ Retrieve the correct TestCase object based on sync_case flag. """
    testcase_log = JobLog.objects.filter(id=testcase_id).first()
    return TestCase.objects.filter(id=testcase_log.testcase.id).first() if sync_case else testcase_log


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
    update_status_based_on_results(testcase_id,
                                   pass_count, fail_count, block_count)


def ensure_directory(path):
    if not os.path.exists(path):
        os.makedirs(path)


def write_script_to_file(filename, content):
    with open(filename, 'w') as file:
        file.write(content)


def get_full_path_for_module(module):
    path = []
    current_module = module
    while current_module:
        path.append(current_module.name)
        current_module = current_module.parent
    return os.path.join(*reversed(path))


def wirte_pytest_project(local_path, test_cases, main_script):
    """生成pytest工程"""
    testcases = JobLog.objects.filter(id__in=test_cases)
    for testcase in testcases:
        # 获取父级产品和模块
        product = testcase.product
        module = testcase.module

        # 创建产品、模块和测试用例的路径
        product_path = os.path.join(local_path, product.name)
        module_path = os.path.join(
            product_path, get_full_path_for_module(module))

        # 确保目录存在
        ensure_directory(product_path)
        ensure_directory(module_path)

        # 写入各自的.py文件
        write_script_to_file(os.path.join(
            product_path, "conftest.py"), 'aaa' or "# Empty script\n")
        write_script_to_file(os.path.join(
            product_path, "main.py"), main_script or "# Empty script\n")
        write_script_to_file(os.path.join(
            module_path, "conftest.py"), module.script or "# Empty script\n")
        write_script_to_file(os.path.join(
            module_path, f"{testcase.number}.py"), testcase.script) if testcase.script else None


def _format_testcases(testcases):
    """初始化待执行用例"""
    result_dict = defaultdict(list)
    for testcase in testcases:
        key, *values = testcase.split('_')
        result_dict[key].extend(values)
    return [(key, values) for key, values in result_dict.items()]


def _distribute_test_cases_to_node(nodes, test_cases):
    """  
    使用轮询策略将测试用例分配给主机  

    :param nodes: 节点列表，包含地址、用户名、密码等信息  
    :param test_cases: 待执行的自动化测试用例列表  
    :return: 一个字典，其中键是包含主机信息的元组，值是一个分配给该主机的测试用例列表  
    """
    # 初始化一个字典来存储结果
    result = {(host['address'], host['username'], host['password']): []
              for host in nodes}

    # 使用轮询策略分配测试用例
    for i, test_case in enumerate(test_cases):
        # 计算当前应该分配到哪台主机
        host_index = i % len(nodes)
        # 获取主机信息
        host_info = (nodes[host_index]['address'],
                     nodes[host_index]['username'],
                     nodes[host_index]['password'])
        # 将测试用例添加到对应主机的列表中
        result[host_info].append(test_case)

    return result

