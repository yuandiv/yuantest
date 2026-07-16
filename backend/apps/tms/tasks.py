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


@app.task
def analyze_execution_result(job_id, job_execution_id):
    """AI自动分析执行结果

    执行完成后自动触发，收集失败用例信息并自动填充analysis字段。

    Args:
        job_id: 任务ID
        job_execution_id: 执行记录ID
    """
    from apps.tms.job.utils.db import update_execution_case
    from apps.tms.models import JobLog, JobExecution

    try:
        job_logs = JobLog.objects.filter(job_execution=job_execution_id)
        failed_logs = []

        for log in job_logs:
            # 检测失败用例（detail字段为"1"或"FAIL"表示失败）
            if log.detail in ("1", "FAIL", "fail", "error"):
                failed_logs.append(log)

        if not failed_logs:
            # 全部通过，无需分析
            return

        # 对每个失败用例进行自动分析
        for log in failed_logs:
            analysis = _auto_analyze_failure(log)
            if analysis:
                update_execution_case(log.id, analysis=analysis)

        # 更新执行记录的分析摘要
        total = job_logs.count()
        failed_count = len(failed_logs)
        analysis_summary = _build_analysis_summary(failed_logs, total)
        JobExecution.objects.filter(id=job_execution_id).update(
            detail=analysis_summary
        )

    except Exception as e:
        traceback.print_exc()


def _auto_analyze_failure(job_log):
    """根据失败用例信息自动分析根因分类

    基于用例脚本、执行日志、步骤等信息进行启发式分类。

    Args:
        job_log: JobLog对象

    Returns:
        str: 分析结论（ENV/CASE/SCRIPT/BUG/TODO）
    """
    # 如果已有分析结论，跳过
    if job_log.analysis:
        return job_log.analysis

    script = job_log.script or ""
    steps = job_log.steps or []
    detail = job_log.detail or ""

    # 启发式规则：根据脚本和执行信息推断根因
    # 无脚本的用例失败 -> 用例问题
    if not script.strip():
        return "CASE"

    # 脚本中有语法错误特征（如SyntaxError、ImportError） -> 脚本问题
    script_error_keywords = ["SyntaxError", "ImportError", "ModuleNotFoundError", "NameError", "IndentationError"]
    if any(kw in (detail or "") for kw in script_error_keywords):
        return "SCRIPT"

    # 脚本中有连接/超时错误特征 -> 环境问题
    env_error_keywords = ["ConnectionError", "TimeoutError", "ConnectionRefused", "connect timed out", "503", "502", "ENOTFOUND"]
    if any(kw in (detail or "") for kw in env_error_keywords):
        return "ENV"

    # 脚本中有断言失败特征 -> 可能是产品缺陷
    assertion_keywords = ["AssertionError", "AssertionError", "expect", "assert", "Expected", "但实际"]
    if any(kw in (detail or "") for kw in assertion_keywords):
        return "BUG"

    # 默认标记为待定
    return "TODO"


def _build_analysis_summary(failed_logs, total):
    """构建执行结果分析摘要

    Args:
        failed_logs: 失败的JobLog列表
        total: 总用例数

    Returns:
        str: 分析摘要文本
    """
    analysis_counts = {"ENV": 0, "CASE": 0, "SCRIPT": 0, "BUG": 0, "TODO": 0}
    for log in failed_logs:
        analysis = log.analysis or "TODO"
        # 重新分析未分类的
        if analysis == "TODO":
            analysis = _auto_analyze_failure(log)
            if analysis and analysis != "TODO":
                from apps.tms.job.utils.db import update_execution_case
                update_execution_case(log.id, analysis=analysis)
        analysis_counts[analysis] = analysis_counts.get(analysis, 0) + 1

    parts = [f"共{total}个用例，{len(failed_logs)}个失败。"]
    parts.append(f"根因分析: 环境问题{analysis_counts.get('ENV', 0)}个, "
                 f"用例问题{analysis_counts.get('CASE', 0)}个, "
                 f"脚本问题{analysis_counts.get('SCRIPT', 0)}个, "
                 f"产品缺陷{analysis_counts.get('BUG', 0)}个, "
                 f"待定{analysis_counts.get('TODO', 0)}个。")
    return " ".join(parts)
