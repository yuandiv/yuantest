# -*- coding: utf-8 -*-
"""
业务流程闭环工具
提供缺陷流转、需求流转、测试执行等业务操作
替代直接修改状态字段，确保状态机校验和操作日志记录
"""

import logging
from django.db import transaction
from django.utils import timezone

logger = logging.getLogger(__name__)


# ============ 缺陷生命周期工具 ============

def _transition_bug_status(args, user=None):
    """
    缺陷状态流转工具（合并查询与执行）
    - action="transition"（默认）：执行缺陷状态流转（需要 bug_id, target_status, 可选 remark）
    - action="get_available"：获取缺陷当前可用的状态转换列表（需要 bug_id）
    """
    action = args.get("action", "transition")
    if action == "get_available":
        return _get_bug_transitions(args, user=user)

    # action="transition"：执行缺陷状态流转
    from apps.tms.bug.views import BUG_TRANSITIONS
    from apps.tms.bug.models import Bug, BugOperate

    bug_id = args.get("bug_id")
    target_status = args.get("target_status")
    remark = args.get("remark", "")

    if not bug_id or not target_status:
        return {"error": "缺少 bug_id 或 target_status 参数"}

    # 获取 bug 对象
    try:
        bug = Bug.objects.get(id=bug_id)
    except Bug.DoesNotExist:
        return {"error": f"未找到缺陷: {bug_id}"}
    except Exception:
        return {"error": f"无效的ID格式: {bug_id}"}

    current_status = bug.status

    # 查找合法转换
    valid_transitions = BUG_TRANSITIONS.get(current_status, [])
    transition = next(
        (t for t in valid_transitions if t["target"] == target_status), None
    )

    if not transition:
        available = [
            {"target": t["target"], "label": t["label"]}
            for t in valid_transitions
        ]
        return {
            "error": f"非法状态转换：{current_status} → {target_status}",
            "current_status": current_status,
            "available_transitions": available,
        }

    # 校验用户权限
    if user and not user.is_superuser and not user.has_perm(transition["permission"]):
        return {
            "error": f"您没有权限执行该操作（需要 {transition['permission']} 权限）",
            "current_status": current_status,
            "required_permission": transition["permission"],
        }

    # 业务约束：转为 resolved 时检查必要字段
    if target_status == "resolved":
        if not bug.resolved_type:
            return {
                "error": "解决缺陷前必须填写解决类型（resolved_type）",
                "current_status": current_status,
                "hint": "请先使用 update_object 设置 resolved_type 和 resolved_version",
            }

    # 执行状态更新（原子操作，确保状态和日志一致）
    with transaction.atomic():
        bug.status = target_status

        # 更新相关时间字段
        if target_status == "resolved":
            bug.resolved_time = timezone.now()
        elif target_status == "closed":
            bug.closed_time = timezone.now()

        bug.save()

        BugOperate.objects.create(
            bug=bug,
            operation=transition["operation"],
            creator=user,
            modifier=user,
        )

    return {
        "msg": f"缺陷状态已从 {current_status} 变更为 {target_status}（{transition['label']}）",
        "bug_id": str(bug.id),
        "bug_name": bug.name,
        "previous_status": current_status,
        "current_status": target_status,
        "operation": transition["operation"],
    }


def _get_bug_transitions(args, user=None):
    """获取缺陷当前可用的状态转换列表"""
    from apps.tms.bug.views import BUG_TRANSITIONS
    from apps.tms.bug.models import Bug

    bug_id = args.get("bug_id")
    if not bug_id:
        return {"error": "缺少 bug_id 参数"}

    try:
        bug = Bug.objects.get(id=bug_id)
    except Bug.DoesNotExist:
        return {"error": f"未找到缺陷: {bug_id}"}

    valid_transitions = BUG_TRANSITIONS.get(bug.status, [])
    available = []
    for t in valid_transitions:
        transition_info = {
            "target": t["target"],
            "label": t["label"],
            "operation": t["operation"],
            "permission": t["permission"],
            "has_permission": True,
        }
        if user and not user.is_superuser:
            transition_info["has_permission"] = user.has_perm(t["permission"])
        available.append(transition_info)

    return {
        "bug_id": str(bug.id),
        "bug_name": bug.name,
        "current_status": bug.status,
        "available_transitions": available,
    }


# ============ 需求流转工具 ============

def _transition_requirement_status(args, user=None):
    """
    需求状态流转工具（合并查询与执行）
    - action="transition"（默认）：执行需求状态流转（需要 requirement_id, target_status, 可选 remark）
    - action="get_available"：获取需求当前可用的状态转换列表（需要 requirement_id）
    """
    action = args.get("action", "transition")
    if action == "get_available":
        return _get_requirement_transitions(args, user=user)

    # action="transition"：执行需求状态流转
    from apps.pms.requirement.views import REQUIREMENT_TRANSITIONS
    from apps.pms.requirement.models import Requirement, RequirementOperate

    requirement_id = args.get("requirement_id")
    target_status = args.get("target_status")
    remark = args.get("remark", "")

    if not requirement_id or not target_status:
        return {"error": "缺少 requirement_id 或 target_status 参数"}

    # 获取需求对象
    try:
        req = Requirement.objects.get(id=requirement_id)
    except Requirement.DoesNotExist:
        return {"error": f"未找到需求: {requirement_id}"}
    except Exception:
        return {"error": f"无效的ID格式: {requirement_id}"}

    current_status = req.status

    # 查找合法转换
    valid_transitions = REQUIREMENT_TRANSITIONS.get(current_status, [])
    transition = next(
        (t for t in valid_transitions if t["target"] == target_status), None
    )

    if not transition:
        available = [
            {"target": t["target"], "label": t["label"]}
            for t in valid_transitions
        ]
        return {
            "error": f"非法状态转换：{current_status} → {target_status}",
            "current_status": current_status,
            "available_transitions": available,
        }

    # 校验用户权限
    if user and not user.is_superuser and not user.has_perm(transition["permission"]):
        return {
            "error": f"您没有权限执行该操作（需要 {transition['permission']} 权限）",
            "current_status": current_status,
            "required_permission": transition["permission"],
        }

    # 执行状态更新（原子操作，确保状态和日志一致）
    with transaction.atomic():
        req.status = target_status

        # 关闭需求时记录关闭信息
        if target_status == "closed":
            req.closed_by = user
            if remark:
                req.closed_remark = remark

        req.save()

        RequirementOperate.objects.create(
            requirement=req,
            operation=transition["operation"],
            creator=user,
            modifier=user,
        )

    return {
        "msg": f"需求状态已从 {current_status} 变更为 {target_status}（{transition['label']}）",
        "requirement_id": str(req.id),
        "requirement_name": req.name,
        "previous_status": current_status,
        "current_status": target_status,
        "operation": transition["operation"],
    }


def _get_requirement_transitions(args, user=None):
    """获取需求当前可用的状态转换列表"""
    from apps.pms.requirement.views import REQUIREMENT_TRANSITIONS
    from apps.pms.requirement.models import Requirement

    requirement_id = args.get("requirement_id")
    if not requirement_id:
        return {"error": "缺少 requirement_id 参数"}

    try:
        req = Requirement.objects.get(id=requirement_id)
    except Requirement.DoesNotExist:
        return {"error": f"未找到需求: {requirement_id}"}

    valid_transitions = REQUIREMENT_TRANSITIONS.get(req.status, [])
    available = []
    for t in valid_transitions:
        transition_info = {
            "target": t["target"],
            "label": t["label"],
            "operation": t["operation"],
            "permission": t["permission"],
            "has_permission": True,
        }
        if user and not user.is_superuser:
            transition_info["has_permission"] = user.has_perm(t["permission"])
        available.append(transition_info)

    return {
        "requirement_id": str(req.id),
        "requirement_name": req.name,
        "current_status": req.status,
        "available_transitions": available,
    }


# ============ 测试执行工具 ============

def _execute_test_job(args, user=None):
    """
    测试执行任务工具（合并启动与查询结果）
    - action="run"（默认）：触发测试执行任务（需要 job_id）
    - action="get_result"：查询测试执行结果（需要 job_id，可选 execution_id）
    """
    action = args.get("action", "run")
    if action == "get_result":
        return _get_job_execution_result(args, user=user)

    # action="run"：触发测试执行任务
    return _run_test_job(args, user=user)


def _run_test_job(args, user=None):
    """
    触发测试执行任务
    调用 Celery 异步任务启动测试计划执行
    """
    from apps.tms.job.models import Job

    job_id = args.get("job_id")
    if not job_id:
        return {"error": "缺少 job_id 参数"}

    try:
        job = Job.objects.get(id=job_id)
    except Job.DoesNotExist:
        return {"error": f"未找到执行任务: {job_id}"}

    # 校验任务当前状态
    if job.status not in ("0", "7"):
        return {
            "error": f"任务当前状态不允许启动（当前状态: {job.status}，仅未执行或已停止的任务可启动）",
            "job_id": str(job.id),
            "current_status": job.status,
        }

    # 触发执行
    try:
        from apps.tms.tasks import start
        start(str(job.id))
        return {
            "msg": f"测试任务已启动",
            "job_id": str(job.id),
            "job_name": job.name,
        }
    except Exception as e:
        return {"error": f"启动测试任务失败: {str(e)}"}


def _get_job_execution_result(args, user=None):
    """
    查询测试执行结果
    返回通过率、失败用例详情、执行状态等信息
    """
    from apps.tms.job.models import Job, JobExecution, JobLog

    job_id = args.get("job_id")
    execution_id = args.get("execution_id")

    if not job_id:
        return {"error": "缺少 job_id 参数"}

    try:
        job = Job.objects.get(id=job_id)
    except Job.DoesNotExist:
        return {"error": f"未找到执行任务: {job_id}"}

    # 获取执行记录
    if execution_id:
        try:
            execution = JobExecution.objects.get(id=execution_id, job_id=job_id)
        except JobExecution.DoesNotExist:
            return {"error": f"未找到执行记录: {execution_id}"}
    else:
        execution = JobExecution.objects.filter(job_id=job_id).order_by("-create_time").first()
        if not execution:
            return {"error": f"任务 {job_id} 暂无执行记录"}

    # 统计用例执行结果
    job_logs = JobLog.objects.filter(job_execution=execution)
    total_cases = job_logs.count()

    # 按结果统计
    result_stats = {}
    failed_cases = []
    for log in job_logs:
        result_key = log.detail if log.detail else "unknown"
        result_stats[result_key] = result_stats.get(result_key, 0) + 1
        # 收集失败用例
        if log.detail in ("1", "FAIL"):
            failed_cases.append({
                "testcase_id": str(log.testcase_id) if log.testcase_id else None,
                "testcase_name": log.name,
                "result": log.detail,
            })

    # 计算通过率
    pass_count = result_stats.get("0", 0) + result_stats.get("PASS", 0)
    pass_rate = (pass_count / total_cases * 100) if total_cases > 0 else 0

    return {
        "job_id": str(job.id),
        "job_name": job.name,
        "execution_id": str(execution.id),
        "execution_status": execution.status if hasattr(execution, "status") else None,
        "run_time": execution.run_time.isoformat() if execution.run_time else None,
        "finished": execution.finished.isoformat() if hasattr(execution, "finished") and execution.finished else None,
        "total_cases": total_cases,
        "pass_count": pass_count,
        "fail_count": len(failed_cases),
        "pass_rate": round(pass_rate, 1),
        "result_distribution": result_stats,
        "failed_cases": failed_cases[:20],  # 限制返回数量
    }
