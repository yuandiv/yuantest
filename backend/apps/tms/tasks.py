import os
import traceback
import subprocess
from time import sleep
from datetime import datetime
from apps.tms.job.utils.db import *
from apps.tms.job.utils.node import execute_step_on_node
from apps.tms.job.utils.distribute import (
    distribute_cases_to_node,
    distribute_cases_by_order,
)
from apps.tms.testcase.project import build_project
from apps.tms.testcase.adapters.registry import get_adapter
from application import settings


def start(job_id):
    """任务执行"""
    update_job(
        job_id,
        status=Status.RUNNING.value,
        percentage=0,
        run_time=datetime.now(),
        finished=None,
    )
    job_execution = init_execution(job_id)
    run_task.delay(
        job_id,
        job_execution.id,
        [
            (testcase.id, [])
            for testcase in JobLog.objects.filter(job_execution=job_execution.id)
        ],
    )


def stop(job_id):
    """停止执行"""
    update_job(job_id, status=Status.STOPPED.value, finished=datetime.now())
    job_execution = Job.objects.filter(id=job_id).first().jobexecution_set.all().first()
    if job_execution:
        update_execution(
            job_execution.id, status=Status.STOPPED.value, finished=datetime.now()
        )


def retry(job_id, job_execution_id, testcases, sync_case=False, executor=None):
    """任务重试"""
    update_job(
        job_id,
        status=Status.RUNNING.value,
        percentage=0,
        run_time=datetime.now(),
        finished=None,
    )
    run_task.delay(
        job_id,
        job_execution_id,
        distribute_cases_by_order(testcases),
        sync_case,
        executor,
    )


@app.task
def run_task(
    job_id, job_execution_id=None, test_cases=None, sync_case=False, executor=None
):
    try:
        job = Job.objects.filter(id=job_id).first()
        # 获取执行节点
        execute_nodes = job.nodes.all()
        # 分配测试用例
        distributions = distribute_cases_to_node(execute_nodes, test_cases)

        if not distributions:
            return update_job(job_id, status=Status.BLOCK.value)

        # 统一脚本执行模式
        execute_with_script(job_id, job_execution_id, distributions, len(test_cases))
        # 所有任务完成后，更新任务状态和执行状态
        finalize_execution(job_id, job_execution_id)
    except Exception as e:
        update_job(
            job_id,
            status=Status.BLOCK.value,
            percentage=100,
            detail=traceback.format_exc(),
            finished=datetime.now(),
        )
        if job_execution_id is not None:
            update_execution(
                job_execution_id, status=Status.BLOCK.value, finished=datetime.now()
            )
        raise


@app.task
def execute_with_script(job_id, job_execution_id, distributions, total_cases):
    """脚本执行模式：根据产品框架类型生成测试项目并执行"""
    for node, test_cases in distributions.items():
        local_path = os.path.join(settings.TARGET_SCRIPTS_ROOT, str(job_execution_id))
        remote_path = settings.TARGET_SCRIPTS_ROOT
        test_case_ids = [test_case[0] for test_case in test_cases]
        selected_testcases = JobLog.objects.filter(id__in=test_case_ids)

        # 获取产品框架类型
        product = selected_testcases.first().product if selected_testcases.exists() else None
        framework_type = getattr(product, 'framework_type', 'pytest') if product else 'pytest'

        # 使用适配器构建项目
        build_project(local_path, product, None, selected_testcases)

        # 同步到远程节点
        async_synchronize_directory.delay(node, local_path, remote_path)

        # 根据框架类型获取执行命令
        adapter = get_adapter(framework_type)
        project_path = os.path.join(remote_path, str(job_execution_id))
        run_cmd = adapter.get_run_command(project_path)

        # 执行（Python 直接执行，Node.js 先 npm install）
        if adapter.runtime == "node":
            execute_step_on_node(node, f"cd {project_path} && npm install && {' '.join(run_cmd)}")
        else:
            execute_step_on_node(node, ' '.join(run_cmd))


@app.task
def async_synchronize_directory(node, local_path, remote_path):
    """使用 rsync 将目录同步复制到远程位置"""
    rsync_command = [
        "rsync",
        "-avz",
        f"{local_path}",
        f"{node[1]}@{node[0]}:{remote_path}",
    ]
    subprocess.run(rsync_command, check=True)


@app.task
def monitor_and_update_progress(testcases_results, job_id, total_cases):
    while not testcases_results.ready():
        sleep(2)
        completed = sum(result.ready() for result in testcases_results.results)
        percentage = (completed / total_cases) * 100
        update_job(job_id, percentage=percentage)
