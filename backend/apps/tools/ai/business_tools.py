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


# ============ 执行结果分析工具 ============

def _analyze_execution_result(args, user=None):
    """分析执行结果，自动分类失败根因

    收集失败用例信息，基于启发式规则和上下文自动推断根因分类。
    """
    job_id = args.get("job_id")
    execution_id = args.get("execution_id")

    if not job_id:
        return {"error": "缺少 job_id 参数"}

    from apps.tms.job.models import Job, JobExecution, JobLog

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

    # 收集失败用例详情
    job_logs = JobLog.objects.filter(job_execution=execution)
    failed_logs = job_logs.filter(detail__in=["1", "FAIL", "fail", "error"])

    analysis_results = []
    analysis_counts = {"ENV": 0, "CASE": 0, "SCRIPT": 0, "BUG": 0, "TODO": 0}

    for log in failed_logs:
        # 收集上下文信息
        context = {
            "joblog_id": str(log.id),
            "testcase_name": log.name,
            "testcase_number": log.number,
            "detail": (log.detail or "")[:500],
            "has_script": bool(log.script and log.script.strip()),
            "script_preview": (log.script or "")[:200] if log.script else "",
            "current_analysis": log.analysis,
        }

        # 启发式分析
        if log.analysis and log.analysis not in ("TODO", "0"):
            analysis = log.analysis
        else:
            analysis = _heuristic_analysis(log)
            # 更新数据库
            if analysis:
                log.analysis = analysis
                log.save(update_fields=["analysis"])

        context["analysis"] = analysis
        analysis_counts[analysis] = analysis_counts.get(analysis, 0) + 1
        analysis_results.append(context)

    total = job_logs.count()
    failed = failed_logs.count()

    return {
        "job_id": str(job.id),
        "job_name": job.name,
        "execution_id": str(execution.id),
        "total_cases": total,
        "failed_cases": failed,
        "pass_rate": round((total - failed) / total * 100, 1) if total > 0 else 0,
        "analysis_distribution": analysis_counts,
        "failed_details": analysis_results[:30],
        "todo_count": analysis_counts.get("TODO", 0),
        "llm_analysis_hint": (
            f"有{analysis_counts.get('TODO', 0)}个用例无法通过启发式规则自动分类，"
            "可通过AI对话请求对这些用例进行深度LLM分析"
        ) if analysis_counts.get("TODO", 0) > 0 else None,
        "summary": (
            f"共{total}个用例，{failed}个失败。"
            f"环境问题{analysis_counts.get('ENV', 0)}个，"
            f"用例问题{analysis_counts.get('CASE', 0)}个，"
            f"脚本问题{analysis_counts.get('SCRIPT', 0)}个，"
            f"产品缺陷{analysis_counts.get('BUG', 0)}个，"
            f"待定{analysis_counts.get('TODO', 0)}个。"
        ),
    }


def _heuristic_analysis(job_log):
    """基于启发式规则分析失败根因

    根据执行日志中的关键词特征推断失败根因分类。

    Args:
        job_log: JobLog对象

    Returns:
        str: 分析结论（ENV/CASE/SCRIPT/BUG/TODO）
    """
    script = job_log.script or ""
    detail = (job_log.detail or "")

    # 无脚本的用例失败 -> 用例问题
    if not script.strip():
        return "CASE"

    # 脚本语法/导入错误 -> 脚本问题
    script_error_keywords = [
        "SyntaxError", "ImportError", "ModuleNotFoundError",
        "NameError", "IndentationError", "TypeError",
    ]
    if any(kw in detail for kw in script_error_keywords):
        return "SCRIPT"

    # 网络/连接/环境错误 -> 环境问题
    env_error_keywords = [
        "ConnectionError", "TimeoutError", "ConnectionRefused",
        "connect timed out", "503", "502", "ENOTFOUND",
        "ECONNREFUSED", "ETIMEDOUT",
    ]
    if any(kw in detail for kw in env_error_keywords):
        return "ENV"

    # 断言失败 -> 产品缺陷
    assertion_keywords = [
        "AssertionError", "Expected", "但实际", "assert ",
    ]
    if any(kw in detail for kw in assertion_keywords):
        return "BUG"

    return "TODO"


# ============ 执行失败自动创建缺陷工具 ============

def _auto_create_bug_from_failure(args, user=None):
    """从测试执行失败自动创建缺陷草稿

    当执行结果分析结论为BUG时，自动收集失败信息生成缺陷草稿。
    缺陷草稿状态为draft，需人工确认后激活。

    Args:
        args: 包含 joblog_id 的字典
        user: 当前用户

    Returns:
        dict: 创建结果
    """
    from apps.tms.job.models import JobLog
    from apps.tms.bug.models import Bug

    joblog_id = args.get("joblog_id")
    if not joblog_id:
        return {"error": "缺少 joblog_id 参数"}

    try:
        joblog = JobLog.objects.select_related('testcase', 'product', 'module').get(id=joblog_id)
    except JobLog.DoesNotExist:
        return {"error": f"未找到执行日志: {joblog_id}"}

    # 仅对分析结论为BUG的失败用例创建缺陷
    if joblog.analysis != "BUG":
        return {"error": f"该用例分析结论为 {joblog.analysis}，非BUG类型，跳过创建缺陷"}

    # 检查是否已有关联缺陷
    testcase = joblog.testcase
    if testcase and testcase.bug_set.exists():
        existing_bug = testcase.bug_set.first()
        return {
            "message": "该用例已关联缺陷，跳过创建",
            "existing_bug_id": str(existing_bug.id),
            "existing_bug_name": existing_bug.name,
        }

    # 构建缺陷信息
    bug_name = f"[测试失败] {joblog.name or joblog.number}"

    # 构建缺陷描述
    desc_parts = [
        f"**来源**: 测试执行自动创建",
        f"**用例编号**: {joblog.number}",
        f"**用例名称**: {joblog.name}",
    ]
    if joblog.detail:
        desc_parts.append(f"**执行日志**:\n```\n{joblog.detail[:1000]}\n```")
    if joblog.steps:
        steps_text = "\n".join(
            f"  {i+1}. {s.get('step', '')} -> {s.get('exp', '')}"
            for i, s in enumerate(joblog.steps[:10])
        )
        desc_parts.append(f"**用例步骤**:\n{steps_text}")

    description = "\n\n".join(desc_parts)

    # 创建缺陷草稿
    bug_data = {
        "product": joblog.product,
        "module": joblog.module,
        "towner": joblog.job.owner if joblog.job else None,
        "name": bug_name[:128],
        "type": "1",  # 功能缺陷
        "priority": "1",  # 高优先级
        "gravity": "2",  # 严重
        "description": description,
    }

    # 移除None值
    bug_data = {k: v for k, v in bug_data.items() if v is not None}

    try:
        bug = Bug.objects.create(**bug_data, creator=user, modifier=user)
        # 关联用例
        if testcase:
            bug.tcs.add(testcase)

        return {
            "message": "缺陷草稿创建成功，请确认后激活",
            "bug_id": str(bug.id),
            "bug_name": bug.name,
            "bug_number": bug.number,
            "status": "draft",
        }
    except Exception as e:
        return {"error": f"创建缺陷失败: {str(e)}"}


# ============ 缺陷根因分析工具 ============

def _analyze_bug_root_cause(args, user=None):
    """AI驱动的缺陷根因分析

    收集缺陷描述、关联用例、执行日志、环境信息，
    基于启发式规则和上下文推断根因类别和修复建议。

    Args:
        args: 包含 bug_id 的字典
        user: 当前用户

    Returns:
        dict: 根因分析报告
    """
    from apps.tms.bug.models import Bug

    bug_id = args.get("bug_id")
    if not bug_id:
        return {"error": "缺少 bug_id 参数"}

    try:
        bug = Bug.objects.select_related('product', 'module', 'version').prefetch_related('tcs').get(id=bug_id)
    except Bug.DoesNotExist:
        return {"error": f"未找到缺陷: {bug_id}"}

    # 收集上下文信息
    context = {
        "bug_id": str(bug.id),
        "bug_name": bug.name,
        "bug_type": bug.type,
        "priority": bug.priority,
        "gravity": bug.gravity,
        "status": bug.status,
        "description": (bug.description or "")[:1000],
        "product_name": bug.product.name if bug.product else "",
        "module_name": bug.module.name if bug.module else "",
        "version_name": bug.version.name if bug.version else "",
    }

    # 收集关联用例信息
    related_testcases = []
    for tc in bug.tcs.all()[:5]:
        tc_info = {
            "id": str(tc.id),
            "name": tc.name,
            "number": tc.number,
            "type": tc.type,
            "has_script": bool(tc.script and tc.script.strip()),
        }
        # 检查用例的最近执行结果
        latest_log = tc.joblog_set.order_by('-create_time').first()
        if latest_log:
            tc_info["latest_result"] = latest_log.detail
            tc_info["latest_analysis"] = latest_log.analysis
        related_testcases.append(tc_info)

    context["related_testcases"] = related_testcases

    # 基于启发式规则推断根因
    root_cause, confidence, reasoning = _infer_root_cause(context)

    # 查找类似历史缺陷
    similar_bugs = _find_similar_bugs(bug)

    return {
        "bug_id": str(bug.id),
        "bug_name": bug.name,
        "root_cause_category": root_cause,
        "confidence": confidence,
        "reasoning": reasoning,
        "context": context,
        "similar_bugs": similar_bugs[:5],
        "fix_suggestions": _generate_fix_suggestions(root_cause, context),
    }


def _infer_root_cause(context):
    """基于上下文信息推断根因类别

    Args:
        context: 缺陷上下文信息

    Returns:
        tuple: (根因类别, 置信度, 推理过程)
    """
    description = context.get("description", "").lower()
    bug_type = context.get("bug_type", "")
    gravity = context.get("gravity", "")
    related_testcases = context.get("related_testcases", [])

    # 推理规则
    # 1. 安全相关关键词 -> 安全缺陷
    security_keywords = ["xss", "sql注入", "csrf", "越权", "注入", "漏洞", "加密", "认证"]
    if any(kw in description for kw in security_keywords):
        return "security_defect", 0.8, f"缺陷描述中包含安全相关关键词"

    # 2. 性能相关关键词 -> 性能缺陷
    performance_keywords = ["慢", "超时", "延迟", "性能", "卡顿", "内存", "cpu", "oom"]
    if any(kw in description for kw in performance_keywords):
        return "performance_defect", 0.8, f"缺陷描述中包含性能相关关键词"

    # 3. 关联用例执行分析结果为SCRIPT -> 脚本/测试问题
    script_analyses = [tc.get("latest_analysis") for tc in related_testcases if tc.get("latest_analysis")]
    if "SCRIPT" in script_analyses:
        return "test_script_issue", 0.7, f"关联用例执行分析结论为SCRIPT(脚本问题)"

    # 4. 关联用例执行分析结果为ENV -> 环境问题
    if "ENV" in script_analyses:
        return "environment_issue", 0.7, f"关联用例执行分析结论为ENV(环境问题)"

    # 5. UI/交互相关关键词 -> 设计缺陷
    ui_keywords = ["样式", "布局", "显示", "界面", "交互", "按钮", "弹窗", "颜色", "字体"]
    if any(kw in description for kw in ui_keywords):
        return "design_defect", 0.6, f"缺陷描述中包含UI/交互相关关键词"

    # 6. 数据相关关键词 -> 数据问题
    data_keywords = ["数据", "字段", "导入", "导出", "查询", "空值", "重复", "丢失"]
    if any(kw in description for kw in data_keywords):
        return "data_issue", 0.6, f"缺陷描述中包含数据相关关键词"

    # 7. 默认 -> 代码缺陷
    return "code_defect", 0.5, "未匹配到特定类别，默认为代码缺陷"


def _find_similar_bugs(bug):
    """查找同一产品下的类似历史缺陷

    基于缺陷名称和描述的相似度匹配。
    优化：增加数据库层面过滤（按状态、模块），减少Python端遍历量。

    Args:
        bug: Bug对象

    Returns:
        list: 类似缺陷列表
    """
    from difflib import SequenceMatcher
    from apps.tms.bug.models import Bug

    similar = []
    # 数据库层面过滤：排除已关闭的缺陷，优先同模块，限制时间范围
    existing_bugs = Bug.objects.filter(
        product_id=bug.product_id,
    ).exclude(
        id=bug.id,
    ).exclude(
        status="closed",  # 排除已关闭的缺陷
    ).select_related("module").only(
        "id", "name", "status", "gravity", "resolved_type", "module_id"
    )

    # 如果有模块信息，优先匹配同模块
    if bug.module_id:
        same_module = existing_bugs.filter(module_id=bug.module_id)
        other_module = existing_bugs.exclude(module_id=bug.module_id)
        existing_bugs = list(same_module[:30]) + list(other_module[:20])
    else:
        existing_bugs = list(existing_bugs[:50])

    for existing in existing_bugs:
        # 名称相似度
        name_similarity = SequenceMatcher(
            None, bug.name.lower(), existing.name.lower()
        ).ratio()

        if name_similarity >= 0.6:
            similar.append({
                "id": str(existing.id),
                "name": existing.name,
                "status": existing.status,
                "gravity": existing.gravity,
                "similarity": round(name_similarity, 2),
                "resolved_type": existing.resolved_type,
            })

    # 按相似度排序
    similar.sort(key=lambda x: x["similarity"], reverse=True)
    return similar


def _generate_fix_suggestions(root_cause, context):
    """根据根因类别生成修复建议

    Args:
        root_cause: 根因类别
        context: 缺陷上下文

    Returns:
        list: 修复建议列表
    """
    suggestions_map = {
        "code_defect": [
            "建议开发人员排查相关代码逻辑",
            "优先修复关联的测试用例失败问题",
            "修复后重新执行关联测试用例验证",
        ],
        "design_defect": [
            "建议产品经理和设计师评审交互设计",
            "确认设计规范的一致性",
            "修复后进行UI走查验证",
        ],
        "security_defect": [
            "建议安全团队进行安全评审",
            "排查输入验证和权限控制",
            "修复后进行安全回归测试",
        ],
        "performance_defect": [
            "建议进行性能分析定位瓶颈",
            "检查数据库查询和网络请求优化空间",
            "修复后进行性能基准测试",
        ],
        "data_issue": [
            "建议检查数据校验逻辑和边界条件",
            "排查数据迁移和同步流程",
            "修复后验证数据完整性",
        ],
        "environment_issue": [
            "建议检查部署配置和环境参数",
            "确认服务依赖是否正常",
            "修复后重新部署验证",
        ],
        "test_script_issue": [
            "建议检查测试脚本的正确性",
            "确认测试数据和环境是否匹配",
            "更新脚本后重新执行验证",
        ],
    }

    return suggestions_map.get(root_cause, ["建议进一步分析根因"])


# ============ 全链路追溯矩阵工具 ============

def _trace_matrix(args, user=None):
    """全链路追溯矩阵

    支持正向追溯（需求->设计->用例->执行->缺陷）和反向追溯（缺陷->用例->设计->需求）。

    Args:
        args: 包含 source_type 和 source_id 的字典，可选 direction

    Returns:
        dict: 追溯矩阵结果
    """
    source_type = args.get("source_type")
    source_id = args.get("source_id")
    direction = args.get("direction", "forward")

    if not source_type or not source_id:
        return {"error": "缺少 source_type 或 source_id 参数"}

    if direction == "forward":
        return _forward_trace(source_type, source_id)
    elif direction == "backward":
        return _backward_trace(source_type, source_id)
    else:
        return {"error": f"不支持的追溯方向: {direction}，请使用 forward 或 backward"}


def _forward_trace(source_type, source_id):
    """正向追溯：从源头追踪到末端

    Args:
        source_type: 源头类型（requirement/design/testcase/bug）
        source_id: 源头对象ID

    Returns:
        dict: 正向追溯结果
    """
    from apps.pms.requirement.models import Requirement
    from apps.tms.testdesign.models import TestDesign
    from apps.tms.testcase.models import TestCase
    from apps.tms.job.models import JobLog
    from apps.tms.bug.models import Bug

    trace = {"source": {"type": source_type, "id": source_id}, "chain": []}

    if source_type == "requirement":
        try:
            req = Requirement.objects.select_related('product').get(id=source_id)
        except Requirement.DoesNotExist:
            return {"error": f"未找到需求: {source_id}"}

        trace["source"]["name"] = req.name

        # 需求 -> 测试设计
        designs = TestDesign.objects.filter(
            product_id=req.product_id, reqs__contains=str(req.id)
        ) if req.product_id else TestDesign.objects.none()
        for design in designs.values("id", "name", "design_source"):
            design_node = {
                "type": "design", "id": str(design["id"]),
                "name": design["name"], "children": [],
            }
            # 设计 -> 用例（通过产品+需求间接关联）
            testcases = req.testcase_set.all()
            for tc in testcases.values("id", "name", "number"):
                tc_node = {
                    "type": "testcase", "id": str(tc["id"]),
                    "name": tc["name"], "number": tc["number"], "children": [],
                }
                # 用例 -> 执行记录
                logs = JobLog.objects.filter(testcase_id=tc["id"]).order_by("-create_time")[:3]
                for log in logs.values("id", "detail", "analysis"):
                    tc_node["children"].append({
                        "type": "execution", "id": str(log["id"]),
                        "result": log["detail"], "analysis": log["analysis"],
                    })
                # 用例 -> 缺陷
                bugs = Bug.objects.filter(tcs__id=tc["id"])
                for bug in bugs.values("id", "name", "status"):
                    tc_node["children"].append({
                        "type": "bug", "id": str(bug["id"]),
                        "name": bug["name"], "status": bug["status"],
                    })
                design_node["children"].append(tc_node)
            trace["chain"].append(design_node)

        # 需求 -> 直接关联用例（不经过设计）
        direct_testcases = req.testcase_set.all()
        existing_tc_ids = set()
        for node in trace["chain"]:
            for child in node.get("children", []):
                existing_tc_ids.add(child["id"])

        for tc in direct_testcases.values("id", "name", "number"):
            if str(tc["id"]) not in existing_tc_ids:
                trace["chain"].append({
                    "type": "testcase", "id": str(tc["id"]),
                    "name": tc["name"], "number": tc["number"],
                    "children": [],
                })

    elif source_type == "design":
        try:
            design = TestDesign.objects.select_related('product').get(id=source_id)
        except TestDesign.DoesNotExist:
            return {"error": f"未找到测试设计: {source_id}"}

        trace["source"]["name"] = design.name

        # 设计 -> 用例（通过产品关联）
        testcases = TestCase.objects.filter(product_id=design.product_id)
        for tc in testcases.values("id", "name", "number"):
            trace["chain"].append({
                "type": "testcase", "id": str(tc["id"]),
                "name": tc["name"], "number": tc["number"],
                "children": [],
            })

    elif source_type == "testcase":
        try:
            tc = TestCase.objects.get(id=source_id)
        except TestCase.DoesNotExist:
            return {"error": f"未找到测试用例: {source_id}"}

        trace["source"]["name"] = tc.name

        # 用例 -> 执行记录
        logs = JobLog.objects.filter(testcase_id=source_id).order_by("-create_time")[:5]
        for log in logs.values("id", "detail", "analysis", "run_time"):
            trace["chain"].append({
                "type": "execution", "id": str(log["id"]),
                "result": log["detail"], "analysis": log["analysis"],
                "run_time": log["run_time"].isoformat() if log["run_time"] else None,
            })

        # 用例 -> 缺陷
        bugs = Bug.objects.filter(tcs__id=source_id)
        for bug in bugs.values("id", "name", "status"):
            trace["chain"].append({
                "type": "bug", "id": str(bug["id"]),
                "name": bug["name"], "status": bug["status"],
            })

    else:
        return {"error": f"不支持的源类型: {source_type}，正向追溯支持: requirement/design/testcase"}

    return trace


def _backward_trace(source_type, source_id):
    """反向追溯：从末端追踪到源头

    Args:
        source_type: 末端类型（bug/execution/testcase/design）
        source_id: 末端对象ID

    Returns:
        dict: 反向追溯结果
    """
    from apps.tms.bug.models import Bug
    from apps.tms.job.models import JobLog
    from apps.tms.testcase.models import TestCase
    from apps.tms.testdesign.models import TestDesign
    from apps.pms.requirement.models import Requirement

    trace = {"source": {"type": source_type, "id": source_id}, "chain": []}

    if source_type == "bug":
        try:
            bug = Bug.objects.select_related('product').get(id=source_id)
        except Bug.DoesNotExist:
            return {"error": f"未找到缺陷: {source_id}"}

        trace["source"]["name"] = bug.name

        # 缺陷 -> 关联用例
        for tc in bug.tcs.all():
            tc_node = {
                "type": "testcase", "id": str(tc.id),
                "name": tc.name, "number": tc.number, "children": [],
            }
            # 用例 -> 关联需求
            for req in tc.reqs.all():
                tc_node["children"].append({
                    "type": "requirement", "id": str(req.id),
                    "name": req.name, "status": req.status,
                })
            trace["chain"].append(tc_node)

    elif source_type == "execution":
        try:
            log = JobLog.objects.select_related('testcase').get(id=source_id)
        except JobLog.DoesNotExist:
            return {"error": f"未找到执行记录: {source_id}"}

        trace["source"]["name"] = log.name or str(log.id)

        # 执行 -> 用例
        if log.testcase:
            tc_node = {
                "type": "testcase", "id": str(log.testcase.id),
                "name": log.testcase.name, "children": [],
            }
            # 用例 -> 需求
            for req in log.testcase.reqs.all():
                tc_node["children"].append({
                    "type": "requirement", "id": str(req.id),
                    "name": req.name, "status": req.status,
                })
            trace["chain"].append(tc_node)

    elif source_type == "testcase":
        try:
            tc = TestCase.objects.get(id=source_id)
        except TestCase.DoesNotExist:
            return {"error": f"未找到测试用例: {source_id}"}

        trace["source"]["name"] = tc.name

        # 用例 -> 需求
        for req in tc.reqs.all():
            trace["chain"].append({
                "type": "requirement", "id": str(req.id),
                "name": req.name, "status": req.status,
            })

        # 用例 -> 测试设计
        designs = TestDesign.objects.filter(
            product_id=tc.product_id, reqs__contains=str(tc.id)
        ) if tc.product_id else TestDesign.objects.none()
        for design in designs.values("id", "name"):
            trace["chain"].append({
                "type": "design", "id": str(design["id"]),
                "name": design["name"],
            })

    else:
        return {"error": f"不支持的源类型: {source_type}，反向追溯支持: bug/execution/testcase"}

    return trace


# ============ 脚本执行失败自动修复工具 ============

def _auto_fix_script(args, user=None):
    """脚本执行失败自动修复

    收集失败日志+原始脚本+用例步骤，生成修复建议。
    注意：实际修复需通过AI对话完成，此工具仅收集上下文和生成修复提示。

    Args:
        args: 包含 joblog_id 的字典
        user: 当前用户

    Returns:
        dict: 修复上下文和建议
    """
    from apps.tms.job.models import JobLog

    joblog_id = args.get("joblog_id")
    if not joblog_id:
        return {"error": "缺少 joblog_id 参数"}

    try:
        joblog = JobLog.objects.select_related('testcase').get(id=joblog_id)
    except JobLog.DoesNotExist:
        return {"error": f"未找到执行日志: {joblog_id}"}

    if joblog.analysis != "SCRIPT":
        return {"error": f"该用例分析结论为 {joblog.analysis}，非SCRIPT类型，跳过修复建议"}

    testcase = joblog.testcase
    if not testcase or not testcase.script:
        return {"error": "关联用例无脚本内容，无法提供修复建议"}

    # 收集修复上下文
    fix_context = {
        "joblog_id": str(joblog.id),
        "testcase_name": joblog.name,
        "testcase_number": joblog.number,
        "error_log": (joblog.detail or "")[:2000],
        "original_script": testcase.script[:3000],
        "testcase_steps": joblog.steps or [],
        "framework_type": testcase.script_config.get("framework_type", "pytest") if testcase.script_config else "pytest",
    }

    # 生成修复提示
    fix_suggestions = _generate_script_fix_suggestions(fix_context)
    fix_context["fix_suggestions"] = fix_suggestions

    return {
        "message": "已收集修复上下文，建议在AI对话中请求修复脚本",
        "fix_context": fix_context,
    }


def _generate_script_fix_suggestions(context):
    """根据错误日志生成脚本修复建议

    Args:
        context: 修复上下文

    Returns:
        list: 修复建议列表
    """
    suggestions = []
    error_log = context.get("error_log", "")
    framework = context.get("framework_type", "pytest")

    if "SyntaxError" in error_log:
        suggestions.append("脚本存在语法错误，请检查括号、缩进和拼写")
    if "ImportError" in error_log or "ModuleNotFoundError" in error_log:
        suggestions.append("脚本存在导入错误，请检查依赖包是否已安装")
    if "AssertionError" in error_log:
        suggestions.append("断言失败，请检查预期结果是否正确或被测系统是否已更新")
    if "TimeoutError" in error_log or "timeout" in error_log.lower():
        suggestions.append("执行超时，请检查是否有死循环或网络等待，考虑添加超时设置")
    if "TypeError" in error_log:
        suggestions.append("类型错误，请检查变量类型是否匹配")
    if "NameError" in error_log:
        suggestions.append("变量名未定义，请检查是否遗漏了变量声明或参数传递")

    if framework == "pytest":
        suggestions.append("建议在AI对话中使用 generate_script 工具重新生成脚本")
    elif framework == "playwright":
        suggestions.append("建议在AI对话中使用 generate_script 工具重新生成 Playwright 脚本")

    if not suggestions:
        suggestions.append("建议在AI对话中描述失败详情，请求AI帮助修复脚本")

    return suggestions


# ============ 重复缺陷自动检测工具 ============

def _check_duplicate_bugs(args, user=None):
    """检查缺陷是否与已有缺陷重复

    基于缺陷名称+描述的相似度检测，结合产品/模块/版本维度过滤。

    Args:
        args: 包含 product_id, name(可选), description(可选), bug_id(可选) 的字典
              如果提供bug_id，则检查该缺陷的重复情况
              如果提供name，则检查待创建缺陷的重复情况

    Returns:
        dict: 重复检测结果
    """
    from difflib import SequenceMatcher
    from apps.tms.bug.models import Bug

    product_id = args.get("product_id")
    bug_id = args.get("bug_id")
    name = args.get("name", "")
    description = args.get("description", "")
    similarity_threshold = args.get("similarity_threshold", 0.7)

    # 如果提供了bug_id，获取该缺陷信息
    if bug_id:
        try:
            bug = Bug.objects.get(id=bug_id)
            product_id = str(bug.product_id)
            name = bug.name
            description = bug.description or ""
        except Bug.DoesNotExist:
            return {"error": f"未找到缺陷: {bug_id}"}

    if not product_id:
        return {"error": "缺少 product_id 参数"}

    if not name:
        return {"error": "缺少缺陷名称"}

    # 查询同产品下的已有缺陷（数据库层面优化过滤）
    existing_bugs = Bug.objects.filter(
        product_id=product_id,
    ).exclude(
        status="closed",  # 排除已关闭的缺陷
    ).only(
        "id", "name", "description", "status", "module_id"
    )
    if bug_id:
        existing_bugs = existing_bugs.exclude(id=bug_id)

    total_count = existing_bugs.count()

    duplicates = []
    for existing in existing_bugs[:100]:
        # 名称精确匹配
        if existing.name.strip().lower() == name.strip().lower():
            duplicates.append({
                "existing_bug_id": str(existing.id),
                "existing_bug_name": existing.name,
                "existing_bug_status": existing.status,
                "similarity": 1.0,
                "match_type": "exact",
            })
            continue

        # 名称相似度匹配
        name_similarity = SequenceMatcher(
            None, name.lower().strip(), existing.name.lower().strip()
        ).ratio()

        if name_similarity >= similarity_threshold:
            duplicates.append({
                "existing_bug_id": str(existing.id),
                "existing_bug_name": existing.name,
                "existing_bug_status": existing.status,
                "similarity": round(name_similarity, 2),
                "match_type": "similar_name",
            })
            continue

        # 描述相似度匹配（仅当名称相似度在0.5-0.7之间时）
        if name_similarity >= 0.5 and description and existing.description:
            desc_similarity = SequenceMatcher(
                None, description.lower()[:500], existing.description.lower()[:500]
            ).ratio()
            combined_similarity = name_similarity * 0.6 + desc_similarity * 0.4

            if combined_similarity >= similarity_threshold:
                duplicates.append({
                    "existing_bug_id": str(existing.id),
                    "existing_bug_name": existing.name,
                    "existing_bug_status": existing.status,
                    "similarity": round(combined_similarity, 2),
                    "match_type": "similar_content",
                })

    # 按相似度排序
    duplicates.sort(key=lambda x: x["similarity"], reverse=True)

    return {
        "product_id": product_id,
        "check_name": name,
        "total_existing": total_count,
        "duplicates_found": len(duplicates),
        "duplicates": duplicates[:10],
    }


# ============ LLM辅助分析工具 ============

def _llm_analyze_failure(args, user=None):
    """对启发式规则无法分类的失败用例进行LLM深度分析

    当 _analyze_execution_result 的启发式规则将失败分类为 TODO 时，
    可调用此工具将用例上下文发送给LLM进行深度根因分析。

    Args:
        args: 包含 joblog_id 的字典，或包含 job_id 的字典（批量分析所有TODO用例）
        user: 当前用户

    Returns:
        dict: LLM分析结果
    """
    from apps.tms.job.models import JobLog, Job, JobExecution

    joblog_id = args.get("joblog_id")
    job_id = args.get("job_id")
    execution_id = args.get("execution_id")

    # 确定分析目标
    if joblog_id:
        # 单个用例分析
        try:
            log = JobLog.objects.select_related("testcase").get(id=joblog_id)
        except JobLog.DoesNotExist:
            return {"error": f"未找到执行日志: {joblog_id}"}
        target_logs = [log]
    elif job_id:
        # 批量分析所有TODO用例
        try:
            job = Job.objects.get(id=job_id)
        except Job.DoesNotExist:
            return {"error": f"未找到执行任务: {job_id}"}

        if execution_id:
            execution = JobExecution.objects.filter(id=execution_id, job_id=job_id).first()
        else:
            execution = JobExecution.objects.filter(job_id=job_id).order_by("-create_time").first()

        if not execution:
            return {"error": f"任务 {job_id} 暂无执行记录"}

        target_logs = list(
            JobLog.objects.filter(
                job_execution=execution,
                detail__in=["1", "FAIL", "fail", "error"],
                analysis__in=["TODO", "0", ""],
            )[:10]  # 限制一次最多分析10个
        )
    else:
        return {"error": "缺少 joblog_id 或 job_id 参数"}

    if not target_logs:
        return {"msg": "没有需要LLM分析的TODO用例", "analyzed_count": 0}

    # 为每个用例构建分析上下文
    analysis_results = []
    for log in target_logs:
        context = {
            "joblog_id": str(log.id),
            "testcase_name": log.name or "",
            "testcase_number": log.number or "",
            "detail": (log.detail or "")[:1000],
            "has_script": bool(log.script and log.script.strip()),
            "script_preview": (log.script or "")[:500] if log.script else "",
            "steps_preview": str(log.steps or "")[:500],
        }

        # 构建LLM分析提示
        analysis_prompt = _build_llm_analysis_prompt(context)

        # 调用LLM进行分析
        llm_result = _call_llm_for_analysis(analysis_prompt)

        # 解析LLM结果
        if llm_result:
            parsed = _parse_llm_analysis_result(llm_result)
            if parsed.get("category"):
                # 更新数据库
                log.analysis = parsed["category"]
                log.save(update_fields=["analysis"])

            analysis_results.append({
                "joblog_id": str(log.id),
                "testcase_name": log.name,
                "previous_analysis": "TODO",
                "llm_analysis": parsed.get("category", "TODO"),
                "confidence": parsed.get("confidence", 0),
                "reasoning": parsed.get("reasoning", ""),
                "source": "llm",
            })
        else:
            analysis_results.append({
                "joblog_id": str(log.id),
                "testcase_name": log.name,
                "previous_analysis": "TODO",
                "llm_analysis": "TODO",
                "error": "LLM分析失败",
                "source": "llm",
            })

    return {
        "analyzed_count": len(analysis_results),
        "results": analysis_results,
    }


def _build_llm_analysis_prompt(context):
    """构建LLM分析提示词

    Args:
        context: 用例执行上下文信息

    Returns:
        str: LLM分析提示词
    """
    return f"""请分析以下测试用例执行失败的根本原因，并分类到以下类别之一：

- ENV: 环境问题（网络、服务不可用、配置错误等）
- CASE: 用例问题（步骤不合理、预置条件缺失等）
- SCRIPT: 脚本问题（语法错误、导入失败、逻辑错误等）
- BUG: 产品缺陷（功能不符合预期、断言失败等）

## 用例信息
- 名称: {context['testcase_name']}
- 编号: {context['testcase_number']}
- 有脚本: {'是' if context['has_script'] else '否'}
- 步骤预览: {context['steps_preview']}

## 脚本预览
{context['script_preview'] if context['has_script'] else '无脚本'}

## 错误详情
{context['detail']}

## 输出格式（严格JSON）
{{"category": "ENV/CASE/SCRIPT/BUG", "confidence": 0.0-1.0, "reasoning": "分析理由"}}"""


def _call_llm_for_analysis(prompt):
    """调用LLM进行分析

    Args:
        prompt: 分析提示词

    Returns:
        str: LLM返回的分析结果，失败返回None
    """
    try:
        from apps.tools.ai.llm_service import call_openai_chat
        result = call_openai_chat(
            messages=[
                {"role": "system", "content": "你是一位专业的测试工程师，擅长分析测试执行失败的根因。请严格按JSON格式输出。"},
                {"role": "user", "content": prompt},
            ],
            temperature=0.1,
            max_tokens=500,
        )
        return result
    except Exception as e:
        logger.error(f"LLM分析调用失败: {e}")
        return None


def _parse_llm_analysis_result(result_text):
    """解析LLM返回的分析结果

    Args:
        result_text: LLM返回的文本

    Returns:
        dict: 解析后的结果
    """
    import json
    valid_categories = {"ENV", "CASE", "SCRIPT", "BUG"}

    try:
        # 尝试提取JSON
        text = result_text.strip()
        if "```json" in text:
            text = text.split("```json")[1].split("```")[0].strip()
        elif "```" in text:
            text = text.split("```")[1].split("```")[0].strip()

        parsed = json.loads(text)
        category = parsed.get("category", "TODO")
        if category not in valid_categories:
            category = "TODO"

        return {
            "category": category,
            "confidence": float(parsed.get("confidence", 0.5)),
            "reasoning": parsed.get("reasoning", ""),
        }
    except (json.JSONDecodeError, ValueError, AttributeError):
        # JSON解析失败，尝试从文本中提取分类
        text_upper = result_text.upper()
        for cat in valid_categories:
            if cat in text_upper:
                return {"category": cat, "confidence": 0.3, "reasoning": "从文本中提取"}
        return {"category": "TODO", "confidence": 0, "reasoning": "无法解析LLM输出"}


# ============ 智能测试闭环反馈工具 ============

def _closed_loop_feedback(args, user=None):
    """智能测试闭环反馈：缺陷->用例优化、执行->设计改进

    通过闭环反馈机制，将缺陷分析结果和执行结果反馈到用例优化，
    实现测试质量的持续改进。

    Args:
        args: 参数字典，包含以下字段：
            - action: 反馈类型，"bug_closed"/"execution_completed"/"review_stale_cases"
            - bug_id: 缺陷ID（action=bug_closed时必填）
            - job_id: 执行任务ID（action=execution_completed时必填）
            - product_id: 产品ID（action=review_stale_cases时必填）
        user: 当前用户

    Returns:
        dict: 反馈结果和建议
    """
    action = args.get("action", "bug_closed")
    if action == "bug_closed":
        return _feedback_bug_closed(args, user=user)
    elif action == "execution_completed":
        return _feedback_execution_completed(args, user=user)
    elif action == "review_stale_cases":
        return _feedback_review_stale_cases(args, user=user)
    else:
        return {"error": f"未知的 action 类型: {action}，可选: bug_closed, execution_completed, review_stale_cases"}


def _feedback_bug_closed(args, user=None):
    """缺陷关闭后评估是否需补充/修改用例

    根据缺陷的根因分类，自动生成用例改进建议。
    """
    from apps.tms.bug.models import Bug

    bug_id = args.get("bug_id")
    if not bug_id:
        return {"error": "缺少 bug_id 参数"}

    try:
        bug = Bug.objects.select_related("product", "module").prefetch_related("tcs").get(id=bug_id)
    except Bug.DoesNotExist:
        return {"error": f"未找到缺陷: {bug_id}"}

    # 获取根因分类（优先使用持久化字段，否则回退到重新分析）
    root_cause = getattr(bug, "root_cause_category", "") or ""
    if not root_cause:
        root_cause = "unknown"

    # 根据根因分类生成用例改进建议
    suggestions_map = {
        "code_defect": {
            "action": "增加回归用例",
            "description": "代码缺陷表明现有用例未能覆盖该代码路径，建议增加回归测试用例确保修复后不再复发",
            "case_type": "0",  # 功能测试
            "suggested_methodology": "EP-等价类划分",
        },
        "design_defect": {
            "action": "增加边界值和异常场景用例",
            "description": "设计缺陷表明需求或设计存在遗漏，建议增加边界值分析和异常场景覆盖",
            "case_type": "0",
            "suggested_methodology": "BVA-边界值分析",
        },
        "security_defect": {
            "action": "增加安全测试用例",
            "description": "安全缺陷表明安全测试覆盖不足，建议增加安全相关测试用例",
            "case_type": "3",  # 安全测试
            "suggested_methodology": "EG-错误推测",
        },
        "performance_defect": {
            "action": "增加性能测试用例",
            "description": "性能缺陷表明性能测试不充分，建议增加性能基准和压力测试",
            "case_type": "1",  # 性能测试
            "suggested_methodology": "EP-等价类划分",
        },
        "data_defect": {
            "action": "增加数据校验用例",
            "description": "数据缺陷表明数据完整性校验不足，建议增加数据边界和一致性测试",
            "case_type": "0",
            "suggested_methodology": "BVA-边界值分析",
        },
        "environment_defect": {
            "action": "增加环境兼容性用例",
            "description": "环境缺陷表明兼容性测试不充分，建议增加环境配置和兼容性测试",
            "case_type": "2",  # 兼容性测试
            "suggested_methodology": "EP-等价类划分",
        },
        "test_script_defect": {
            "action": "修复测试脚本",
            "description": "测试脚本缺陷建议修复现有脚本而非新增用例，可使用 auto_fix_script 工具",
            "case_type": None,
            "suggested_methodology": None,
        },
    }

    suggestion = suggestions_map.get(root_cause, {
        "action": "评估用例覆盖度",
        "description": f"未知根因类型({root_cause})，建议人工评估当前用例覆盖度并补充遗漏场景",
        "case_type": "0",
        "suggested_methodology": "EP-等价类划分",
    })

    # 收集关联用例信息
    related_cases = []
    for tc in bug.tcs.all()[:10]:
        related_cases.append({
            "id": str(tc.id),
            "name": tc.name,
            "status": tc.status,
        })

    return {
        "bug_id": str(bug.id),
        "bug_name": bug.name,
        "root_cause_category": root_cause,
        "feedback_suggestion": suggestion,
        "related_cases": related_cases,
        "product_id": str(bug.product_id) if bug.product_id else None,
        "module_id": str(bug.module_id) if bug.module_id else None,
    }


def _feedback_execution_completed(args, user=None):
    """执行完成后更新用例有效性评分

    根据执行结果（通过/失败/BUG）自动更新用例的有效性评分，
    评分过低的用例自动标记为"待优化"状态。
    """
    from apps.tms.job.models import Job, JobExecution, JobLog
    from apps.tms.testcase.models import TestCase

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

    # 统计用例执行结果并更新评分
    job_logs = JobLog.objects.filter(job_execution=execution)
    updated_cases = []

    for log in job_logs:
        if not log.testcase_id:
            continue

        try:
            testcase = TestCase.objects.get(id=log.testcase_id)
        except TestCase.DoesNotExist:
            continue

        # 获取当前评分
        current_score = getattr(testcase, "effectiveness_score", 0.0) or 0.0

        # 根据执行结果调整评分
        if log.detail in ("0", "PASS", "pass"):
            # 通过 → 评分+5
            new_score = min(current_score + 5, 100)
        elif log.detail in ("1", "FAIL", "fail") and log.analysis == "BUG":
            # 失败(BUG) → 评分+10（发现了缺陷，说明用例有效）
            new_score = min(current_score + 10, 100)
        elif log.detail in ("1", "FAIL", "fail", "error"):
            # 失败(非BUG) → 评分-5
            new_score = max(current_score - 5, 0)
        else:
            continue

        # 更新评分
        if hasattr(testcase, "effectiveness_score"):
            testcase.effectiveness_score = new_score

            # 评分<30 → 自动标记为"待优化"
            if new_score < 30:
                testcase.status = "2"  # 待优化

            testcase.save(update_fields=["effectiveness_score", "status", "update_time"])

            updated_cases.append({
                "testcase_id": str(testcase.id),
                "name": testcase.name,
                "result": log.detail,
                "analysis": log.analysis,
                "old_score": current_score,
                "new_score": new_score,
                "status": testcase.status,
            })

    return {
        "job_id": str(job.id),
        "execution_id": str(execution.id),
        "cases_updated": len(updated_cases),
        "details": updated_cases[:20],
    }


def _feedback_review_stale_cases(args, user=None):
    """检查长期未执行或持续失败的用例

    找出产品下需要关注的用例，包括长期未执行、持续失败、评分过低等。
    """
    from apps.tms.testcase.models import TestCase
    from apps.tms.job.models import JobLog
    from datetime import timedelta
    from django.utils import timezone

    product_id = args.get("product_id")
    if not product_id:
        return {"error": "缺少 product_id 参数"}

    # 查找产品下所有用例
    cases = TestCase.objects.filter(product_id=product_id)
    total = cases.count()

    stale_cases = []
    never_executed = 0
    always_failing = 0
    low_score = 0

    for case in cases[:200]:  # 限制检查数量
        # 检查执行历史
        logs = JobLog.objects.filter(testcase_id=case.id)
        log_count = logs.count()

        if log_count == 0:
            never_executed += 1
            stale_cases.append({
                "id": str(case.id),
                "name": case.name,
                "reason": "从未执行",
                "status": case.status,
            })
            continue

        # 检查最近5次执行结果
        recent_logs = logs.order_by("-create_time")[:5]
        fail_count = sum(1 for l in recent_logs if l.detail in ("1", "FAIL", "fail", "error"))

        if fail_count >= 3:
            always_failing += 1
            stale_cases.append({
                "id": str(case.id),
                "name": case.name,
                "reason": f"最近5次执行中失败{fail_count}次",
                "status": case.status,
            })
            continue

        # 检查评分
        score = getattr(case, "effectiveness_score", 0.0) or 0.0
        if score < 30:
            low_score += 1
            stale_cases.append({
                "id": str(case.id),
                "name": case.name,
                "reason": f"有效性评分过低({score}分)",
                "status": case.status,
            })

    return {
        "product_id": product_id,
        "total_cases": total,
        "stale_cases_found": len(stale_cases),
        "never_executed": never_executed,
        "always_failing": always_failing,
        "low_score": low_score,
        "stale_cases": stale_cases[:20],
        "suggestion": f"共发现 {len(stale_cases)} 个需关注的用例，建议优先优化持续失败的用例",
    }


# ============ 测试报告自动生成工具 ============

def _generate_test_report(args, user=None):
    """基于执行记录自动生成测试报告

    收集执行数据，生成结构化测试报告内容，填充到TestReport.content字段。

    Args:
        args: 参数字典，包含以下字段：
            - report_id: 报告ID（必填，用于更新已有报告）
            - job_id: 执行任务ID（可选，自动关联最近执行记录）
            - execution_id: 执行记录ID（可选，指定特定执行记录）
        user: 当前用户

    Returns:
        dict: 报告生成结果
    """
    from apps.tms.testreport.models import TestReport
    from apps.tms.job.models import Job, JobExecution, JobLog
    from apps.tms.bug.models import Bug
    from apps.tms.testcase.models import TestCase

    report_id = args.get("report_id")
    job_id = args.get("job_id")
    execution_id = args.get("execution_id")

    if not report_id:
        return {"error": "缺少 report_id 参数"}

    try:
        report = TestReport.objects.select_related("product", "testplan").get(id=report_id)
    except TestReport.DoesNotExist:
        return {"error": f"未找到测试报告: {report_id}"}

    # 确定数据来源
    if execution_id:
        try:
            execution = JobExecution.objects.get(id=execution_id)
        except JobExecution.DoesNotExist:
            return {"error": f"未找到执行记录: {execution_id}"}
    elif job_id:
        execution = JobExecution.objects.filter(job_id=job_id).order_by("-create_time").first()
        if not execution:
            return {"error": f"任务 {job_id} 暂无执行记录"}
    else:
        # 通过测试计划关联查找最近的执行记录
        if report.testplan_id:
            execution = JobExecution.objects.filter(
                job_id__testplan_id=report.testplan_id
            ).order_by("-create_time").first()
        else:
            execution = None

    # 收集执行数据
    content = {
        "summary": {},
        "module_coverage": [],
        "defect_distribution": [],
        "risk_items": [],
        "improvement_suggestions": [],
    }

    if execution:
        job_logs = JobLog.objects.filter(job_execution=execution)
        total = job_logs.count()
        pass_count = job_logs.filter(detail__in=["0", "PASS", "pass"]).count()
        fail_count = job_logs.filter(detail__in=["1", "FAIL", "fail"]).count()
        error_count = job_logs.filter(detail__in=["error"]).count()
        block_count = job_logs.filter(detail__in=["2", "BLOCK", "block"]).count()

        # 执行概要
        content["summary"] = {
            "total_cases": total,
            "pass_count": pass_count,
            "fail_count": fail_count,
            "error_count": error_count,
            "block_count": block_count,
            "pass_rate": round(pass_count / total * 100, 1) if total > 0 else 0,
            "execution_id": str(execution.id),
            "execution_start": execution.run_time.isoformat() if execution.run_time else None,
        }

        # 模块级覆盖率
        if report.product_id:
            module_cases = {}
            cases = TestCase.objects.filter(product_id=report.product_id)
            for case in cases:
                module_name = str(case.module_id) if case.module_id else "未分类"
                if module_name not in module_cases:
                    module_cases[module_name] = {"total": 0, "passed": 0, "failed": 0}
                module_cases[module_name]["total"] += 1

            for log in job_logs:
                if log.testcase_id:
                    tc = TestCase.objects.filter(id=log.testcase_id).first()
                    if tc:
                        module_name = str(tc.module_id) if tc.module_id else "未分类"
                        if module_name in module_cases:
                            if log.detail in ("0", "PASS", "pass"):
                                module_cases[module_name]["passed"] += 1
                            elif log.detail in ("1", "FAIL", "fail", "error"):
                                module_cases[module_name]["failed"] += 1

            for module_name, data in module_cases.items():
                total_m = data["total"]
                content["module_coverage"].append({
                    "module": module_name,
                    "total": total_m,
                    "passed": data["passed"],
                    "failed": data["failed"],
                    "coverage": round(data["passed"] / total_m * 100, 1) if total_m > 0 else 0,
                })

        # 缺陷分布
        if report.product_id:
            bugs = Bug.objects.filter(product_id=report.product_id)
            severity_dist = {}
            status_dist = {}
            for bug in bugs:
                severity_dist[bug.gravity] = severity_dist.get(bug.gravity, 0) + 1
                status_dist[bug.status] = status_dist.get(bug.status, 0) + 1

            content["defect_distribution"] = {
                "total_bugs": bugs.count(),
                "by_severity": severity_dist,
                "by_status": status_dist,
            }

        # 风险项
        if fail_count > 0:
            content["risk_items"].append({
                "level": "high",
                "description": f"有 {fail_count} 个用例执行失败，需优先排查",
            })
        if block_count > 0:
            content["risk_items"].append({
                "level": "medium",
                "description": f"有 {block_count} 个用例被阻塞，需解除阻塞后重新执行",
            })

        # 改进建议
        pass_rate = pass_count / total * 100 if total > 0 else 0
        if pass_rate < 80:
            content["improvement_suggestions"].append(
                f"通过率({pass_rate:.1f}%)低于80%基准，建议排查失败用例根因"
            )
        if block_count > total * 0.1:
            content["improvement_suggestions"].append(
                "阻塞用例占比超过10%，建议检查环境配置和前置依赖"
            )
        if not content["improvement_suggestions"]:
            content["improvement_suggestions"].append("测试执行情况良好，建议持续监控回归率")
    else:
        content["summary"] = {"note": "未找到关联的执行记录，报告内容为空"}

    # 保存到报告
    report.content = content
    report.save(update_fields=["content", "update_time"])

    return {
        "report_id": str(report.id),
        "report_name": report.name,
        "content_generated": True,
        "summary": content.get("summary", {}),
        "risk_items_count": len(content.get("risk_items", [])),
        "suggestions_count": len(content.get("improvement_suggestions", [])),
    }


# ============ 用例去重工具 ============

def _deduplicate_testcases(args, user=None):
    """检测并合并重复的测试用例

    基于名称相似度和步骤内容相似度检测冗余用例，返回合并建议。

    Args:
        args: 参数字典，包含以下字段：
            - product_id: 产品ID（必填）
            - module_id: 模块ID（可选，限定范围）
            - similarity_threshold: 相似度阈值（默认0.8）
        user: 当前用户

    Returns:
        dict: 去重检测结果
    """
    from difflib import SequenceMatcher
    from apps.tms.testcase.models import TestCase

    product_id = args.get("product_id")
    module_id = args.get("module_id")
    similarity_threshold = args.get("similarity_threshold", 0.8)

    if not product_id:
        return {"error": "缺少 product_id 参数"}

    # 查询用例
    cases_qs = TestCase.objects.filter(product_id=product_id)
    if module_id:
        cases_qs = cases_qs.filter(module_id=module_id)

    cases = list(cases_qs.values("id", "name", "steps", "module_id")[:200])
    total = len(cases)

    duplicates = []
    checked = set()

    for i, case_a in enumerate(cases):
        for j, case_b in enumerate(cases):
            if j <= i:
                continue

            pair_key = f"{case_a['id']}_{case_b['id']}"
            if pair_key in checked:
                continue
            checked.add(pair_key)

            # 名称相似度
            name_sim = SequenceMatcher(
                None,
                case_a["name"].lower().strip(),
                case_b["name"].lower().strip(),
            ).ratio()

            # 步骤内容相似度（仅在名称相似度超过阈值一半时计算）
            step_sim = 0.0
            if name_sim >= similarity_threshold * 0.5:
                steps_a = str(case_a.get("steps", []))
                steps_b = str(case_b.get("steps", []))
                if steps_a and steps_b:
                    step_sim = SequenceMatcher(
                        None, steps_a.lower(), steps_b.lower()
                    ).ratio()

            # 综合相似度
            combined = name_sim * 0.6 + step_sim * 0.4

            if combined >= similarity_threshold:
                duplicates.append({
                    "case_a": {
                        "id": str(case_a["id"]),
                        "name": case_a["name"],
                    },
                    "case_b": {
                        "id": str(case_b["id"]),
                        "name": case_b["name"],
                    },
                    "name_similarity": round(name_sim, 2),
                    "step_similarity": round(step_sim, 2),
                    "combined_similarity": round(combined, 2),
                    "merge_suggestion": (
                        "建议保留步骤更完整的用例，合并预期结果"
                        if step_sim > 0.7
                        else "建议检查两用例是否覆盖相同测试点，保留更完整的版本"
                    ),
                })

    # 按综合相似度排序
    duplicates.sort(key=lambda x: x["combined_similarity"], reverse=True)

    return {
        "product_id": product_id,
        "total_cases": total,
        "duplicates_found": len(duplicates),
        "duplicates": duplicates[:20],
        "suggestion": (
            f"发现 {len(duplicates)} 组疑似重复用例，建议合并冗余用例"
            if duplicates
            else "未发现重复用例"
        ),
    }


# ============ 缺陷趋势预测工具 ============

def _predict_defect_trend(args, user=None):
    """基于历史缺陷数据预测缺陷趋势

    分析缺陷收敛趋势、重启率、修复时长等指标，生成预警信息。

    Args:
        args: 参数字典，包含以下字段：
            - product_id: 产品ID（必填）
            - days: 分析天数（默认30）
        user: 当前用户

    Returns:
        dict: 趋势预测结果
    """
    from apps.tms.bug.models import Bug
    from django.utils import timezone
    from datetime import timedelta

    product_id = args.get("product_id")
    days = args.get("days", 30)

    if not product_id:
        return {"error": "缺少 product_id 参数"}

    end_date = timezone.now()
    start_date = end_date - timedelta(days=days)

    # 查询时间范围内的缺陷
    bugs = Bug.objects.filter(
        product_id=product_id,
        create_time__gte=start_date,
    )

    total_bugs = bugs.count()
    if total_bugs == 0:
        return {
            "product_id": product_id,
            "period_days": days,
            "total_bugs": 0,
            "trend": "no_data",
            "warning": None,
        }

    # 按周统计新增缺陷数
    weekly_counts = {}
    for bug in bugs.only("create_time", "status", "resolved_time"):
        week_key = bug.create_time.strftime("%Y-W%W")
        weekly_counts[week_key] = weekly_counts.get(week_key, 0) + 1

    # 计算收敛趋势：最近一周vs之前一周
    sorted_weeks = sorted(weekly_counts.keys())
    trend_direction = "stable"
    if len(sorted_weeks) >= 2:
        latest_week = weekly_counts[sorted_weeks[-1]]
        previous_week = weekly_counts[sorted_weeks[-2]]
        if latest_week < previous_week * 0.7:
            trend_direction = "converging"
        elif latest_week > previous_week * 1.3:
            trend_direction = "diverging"

    # 计算重启率（reactivated比例）
    from apps.tms.bug.models import BugOperate
    total_operations = BugOperate.objects.filter(
        bug__product_id=product_id,
        create_time__gte=start_date,
    ).count()
    reactivate_count = BugOperate.objects.filter(
        bug__product_id=product_id,
        operation="ACTIVATE",
        create_time__gte=start_date,
    ).count()
    reactivate_rate = reactivate_count / total_bugs if total_bugs > 0 else 0

    # 计算平均修复时长
    resolved_bugs = bugs.filter(
        status__in=["resolved", "closed"],
        resolved_time__isnull=False,
    )
    fix_durations = []
    for bug in resolved_bugs.only("create_time", "resolved_time"):
        duration = (bug.resolved_time - bug.create_time).total_seconds() / 3600  # 小时
        fix_durations.append(duration)

    avg_fix_hours = sum(fix_durations) / len(fix_durations) if fix_durations else 0

    # 按严重性分布
    severity_dist = {}
    for bug in bugs.only("gravity"):
        severity_dist[bug.gravity] = severity_dist.get(bug.gravity, 0) + 1

    # 生成预警
    warnings = []
    if trend_direction == "diverging":
        warnings.append({
            "level": "high",
            "message": "缺陷新增趋势上升，未呈现收敛迹象，需关注产品质量",
        })
    if reactivate_rate > 0.3:
        warnings.append({
            "level": "medium",
            "message": f"缺陷重启率({reactivate_rate:.0%})偏高，修复质量需改善",
        })
    if avg_fix_hours > 72:  # 超过3天
        warnings.append({
            "level": "medium",
            "message": f"平均修复时长({avg_fix_hours:.0f}小时)偏长，需优化修复流程",
        })

    return {
        "product_id": product_id,
        "period_days": days,
        "total_bugs": total_bugs,
        "weekly_counts": weekly_counts,
        "trend_direction": trend_direction,
        "reactivate_rate": round(reactivate_rate, 2),
        "avg_fix_hours": round(avg_fix_hours, 1),
        "severity_distribution": severity_dist,
        "warnings": warnings,
        "summary": (
            f"近{days}天共{total_bugs}个缺陷，趋势{trend_direction}，"
            f"重启率{reactivate_rate:.0%}，平均修复{avg_fix_hours:.0f}小时"
        ),
    }
