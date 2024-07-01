
import os
import json
import signal
import traceback
import subprocess
from time import sleep
from celery import signals, group
from datetime import datetime
from collections import defaultdict
from apps.tms.job.db import *
from application import settings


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

            async_testcase_results = group(
                run_testcase.s(node, remote_path, testcase,
                               executor, params, sync_case)
                for node, node_testcases in distributions.items()
                for testcase in node_testcases
            ).apply_async()

            # for node, node_testcases in distributions.items():
            #     async_script(node, local_path, remote_path)
            #     tasks = group(run_testcase.s(node, remote_path, testcase, executor, params, sync_case)
            #                   for testcase in node_testcases).apply_async()
            #     async_result = tasks.apply_async()
            #     async_results.append(async_result)

            while not async_testcase_results.ready():
                sleep(2)
                # 统计执行完成的用例个数
                completed = sum(result.ready()
                                for result in async_testcase_results.results)
                # 更新任务进度
                percentage = (completed/len(all_test_cases))*100
                update_job(job_id, percentage=percentage)
                # if (policy == '0'):
                # # 执行策略为并发执行
                # tasks = group(run_testcase.s(node, remote_path, testcase, executor, params, sync_case)
                #               for testcase in test_cases).apply_async()
                # while not tasks.ready():
                #     sleep(2)
                #     # 统计执行完成的用例个数
                #     completed = sum(result.ready()
                #                     for result in tasks.results)
                #     # 更新任务进度
                #     percentage = (completed/len(test_cases))*100
                #     update_job(job_id, percentage=percentage)
                # else:
                #     # 执行策略为顺序执行
                #     for i, testcase in enumerate(test_cases):
                #         run_testcase(node, remote_path, testcase,
                #                      executor, params, sync_case)
                #         percentage = (i + 1) / len(test_cases) * 100
                #         update_job(job_id, percentage=percentage)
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
                run_script(os.path.join(settings.TARGET_SCRIPTS_ROOT,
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
def run_node(node, local_path, remote_path, test_cases, sync_case=False, params={}, executor=None):
    async_script(node, local_path, remote_path)
    tasks = group(run_testcase.s(node, remote_path, testcase, executor, params, sync_case)
                  for testcase in test_cases).apply_async()


@app.task
def run_testcase(node, remote_path=None, testcase=None, executor=None, params={}, sync_case=False):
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
        if (node and remote_path):
            testcase_steps = testcase_obj.steps
            for i, step in enumerate(testcase_steps):
                if not step_ids or str(i+1) in step_ids:
                    testcase_steps[i] = run_step(node,
                                                 remote_path, params, step)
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
def run_step(node, remote_path, params, step):
    if (step.get('exp')):
        try:
            step['detail'] = ''
            step = run_script(node, remote_path, params, step)
        except:
            step['result'] = Result.BLOCK.value
            step['detail'] = step['detail'] + traceback.format_exc()
    else:
        step['result'] = Result.BLOCK.value
    return step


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


def async_script(node, local_path, remote_path):
    # 将组装好的pytest工程，移动至目标执行节点
    rsync_command = f'rsync -avz .{local_path} {
        node[1]}@{node[0]}:{remote_path}'
    print(rsync_command)
    subprocess.run(rsync_command, shell=True)


def run_script(node, remote_path, params, step):
    # 启动执行节点的执行程序，开始执行并收集执行进展
    command = f'ssh {
        node[1]}@{node[0]} "python3 {remote_path} {params} {step}"'
    print(command)
    subprocess.run(command, shell=True)


def wirte_pytest_project(local_path, test_cases, main_script):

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
