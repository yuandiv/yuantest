# -*- coding: utf-8 -*-
"""
需求专用 Function Calling 工具实现
提供需求质量检查、覆盖度分析、重复检测、隐含需求挖掘功能
"""

import json
import logging
from difflib import SequenceMatcher

from django.db.models import Count, Q

logger = logging.getLogger(__name__)


def _get_requirement_model():
    from apps.pms.requirement.models import Requirement
    return Requirement


def _check_requirement_quality(args, user=None):
    """检查需求质量（客观指标 + AI 可用的上下文），可选包含重复检测"""
    requirement_id = args.get("requirement_id")
    include_duplicates = args.get("include_duplicates", False)
    Requirement = _get_requirement_model()

    try:
        req = Requirement.objects.select_related('product', 'module').prefetch_related('testcase_set').get(id=requirement_id)
    except Requirement.DoesNotExist:
        return {"error": f"未找到需求: {requirement_id}"}

    # 第一步：程序化计算客观指标
    desc_text = req.desc or ""
    criteria_text = req.criteria or ""

    objective_metrics = {
        "has_name": bool(req.name and len(req.name.strip()) > 0),
        "name_length": len(req.name) if req.name else 0,
        "has_desc": bool(desc_text and len(desc_text.strip()) > 10),
        "desc_length": len(desc_text),
        "desc_word_count": len(desc_text.split()) if desc_text else 0,
        "has_criteria": bool(criteria_text and len(criteria_text.strip()) > 10),
        "criteria_length": len(criteria_text),
        "criteria_count": len([line for line in criteria_text.split('\n') if line.strip()]) if criteria_text else 0,
        "has_module": req.module_id is not None,
        "has_version": req.version_id is not None,
        "has_owner": req.owner_id is not None,
        "has_testcase": req.testcase_set.count() > 0,
        "testcase_count": req.testcase_set.count(),
        "status": req.status,
        "priority": req.priority,
        "classify": req.classify,
        "origin": req.origin,
    }

    # 第二步：计算客观完整性评分
    completeness_score = 0
    completeness_issues = []

    if objective_metrics["has_name"]:
        completeness_score += 15
    else:
        completeness_issues.append({"type": "completeness", "severity": "critical", "message": "需求名称为空"})

    if objective_metrics["has_desc"]:
        completeness_score += 25
        if objective_metrics["desc_length"] < 50:
            completeness_issues.append({"type": "completeness", "severity": "medium", "message": "需求描述过短，建议补充详细说明"})
    else:
        completeness_issues.append({"type": "completeness", "severity": "high", "message": "需求描述为空或过短"})

    if objective_metrics["has_criteria"]:
        completeness_score += 25
        if objective_metrics["criteria_count"] < 2:
            completeness_issues.append({"type": "completeness", "severity": "medium", "message": "验收标准条目过少，建议补充更多验收条件"})
    else:
        completeness_issues.append({"type": "completeness", "severity": "high", "message": "验收标准为空，无法验证需求是否满足"})

    if objective_metrics["has_owner"]:
        completeness_score += 10
    else:
        completeness_issues.append({"type": "completeness", "severity": "medium", "message": "未指定负责人"})

    if objective_metrics["has_module"]:
        completeness_score += 10
    else:
        completeness_issues.append({"type": "completeness", "severity": "low", "message": "未关联模块"})

    if objective_metrics["has_testcase"]:
        completeness_score += 15
    else:
        completeness_issues.append({"type": "completeness", "severity": "medium", "message": "未关联测试用例"})

    result = {
        "requirement_id": str(req.id),
        "requirement_name": req.name,
        "objective_metrics": objective_metrics,
        "completeness_score": completeness_score,
        "completeness_issues": completeness_issues,
        "requirement_data": {
            "name": req.name,
            "desc": desc_text[:500] if desc_text else "",
            "criteria": criteria_text[:500] if criteria_text else "",
            "priority": req.priority,
            "classify": req.classify,
            "status": req.status,
        },
    }

    # 第三步：可选的重复检测
    if include_duplicates and req.product_id:
        similarity_threshold = args.get("similarity_threshold", 0.7)
        existing_reqs = list(
            Requirement.objects.filter(product_id=req.product_id).values_list('name', 'id')
        )
        duplicates = []
        for existing_name, existing_id in existing_reqs:
            if str(existing_id) == str(req.id):
                continue
            if req.name.strip() == existing_name.strip():
                duplicates.append({
                    "existing_name": existing_name,
                    "existing_id": str(existing_id),
                    "similarity": 1.0,
                    "match_type": "exact",
                })
                continue
            similarity = SequenceMatcher(
                None, req.name.lower().strip(), existing_name.lower().strip()
            ).ratio()
            if similarity >= similarity_threshold:
                duplicates.append({
                    "existing_name": existing_name,
                    "existing_id": str(existing_id),
                    "similarity": round(similarity, 2),
                    "match_type": "similar",
                })
        result["duplicates"] = duplicates
        result["duplicates_found"] = len(duplicates)

    return result


def _analyze_requirement_coverage(args, user=None):
    """分析需求与测试用例的覆盖关系"""
    product_id = args.get("product_id")
    requirement_ids = args.get("requirement_ids", [])

    Requirement = _get_requirement_model()

    qs = Requirement.objects.filter(product_id=product_id)
    if requirement_ids:
        qs = qs.filter(id__in=requirement_ids)

    requirements = qs.prefetch_related('testcase_set').all()

    covered = []
    uncovered = []
    coverage_details = []

    for req in requirements:
        testcase_count = req.testcase_set.count()
        detail = {
            "requirement_id": str(req.id),
            "requirement_name": req.name,
            "testcase_count": testcase_count,
            "status": req.status,
        }
        coverage_details.append(detail)

        if testcase_count > 0:
            covered.append(detail)
        else:
            uncovered.append(detail)

    total = len(requirements)
    coverage_rate = (len(covered) / total * 100) if total > 0 else 0

    return {
        "product_id": product_id,
        "total_requirements": total,
        "covered_count": len(covered),
        "uncovered_count": len(uncovered),
        "coverage_rate": round(coverage_rate, 1),
        "uncovered_requirements": uncovered,
        "coverage_details": coverage_details,
    }


def _check_requirement_duplicates(args, user=None):
    """检查需求之间的重复/相似情况"""
    product_id = args.get("product_id")
    requirement_names = args.get("requirement_names", [])
    similarity_threshold = args.get("similarity_threshold", 0.7)

    Requirement = _get_requirement_model()

    # 查询同产品下已有需求
    existing_reqs = list(
        Requirement.objects.filter(product_id=product_id).values_list('name', 'id')
    )

    duplicates = []

    for new_name in requirement_names:
        for existing_name, existing_id in existing_reqs:
            # 精确匹配
            if new_name.strip() == existing_name.strip():
                duplicates.append({
                    "new_name": new_name,
                    "existing_name": existing_name,
                    "existing_id": str(existing_id),
                    "similarity": 1.0,
                    "match_type": "exact",
                })
                continue

            # 相似度匹配
            similarity = SequenceMatcher(
                None, new_name.lower().strip(), existing_name.lower().strip()
            ).ratio()

            if similarity >= similarity_threshold:
                duplicates.append({
                    "new_name": new_name,
                    "existing_name": existing_name,
                    "existing_id": str(existing_id),
                    "similarity": round(similarity, 2),
                    "match_type": "similar",
                })

    return {
        "product_id": product_id,
        "total_existing": len(existing_reqs),
        "total_new": len(requirement_names),
        "duplicates_found": len(duplicates),
        "duplicates": duplicates,
    }


def _discover_implicit_requirements(args, user=None):
    """从显式需求中挖掘隐含需求（提供客观上下文供 AI 推理）"""
    requirement_id = args.get("requirement_id")
    Requirement = _get_requirement_model()

    try:
        req = Requirement.objects.select_related('product', 'module').get(id=requirement_id)
    except Requirement.DoesNotExist:
        return {"error": f"未找到需求: {requirement_id}"}

    # 收集需求上下文信息，供 AI 进行隐含需求推理
    desc_text = req.desc or ""
    criteria_text = req.criteria or ""

    # 辅助上下文提示：关键词匹配结果供 LLM 参考，不作为分类依据
    # LLM 应根据需求内容语义判断涉及的领域，而非仅依赖关键词
    context_hints = []

    # 检测是否涉及数据处理（辅助提示）
    data_keywords = ['数据', '存储', '查询', '导入', '导出', '解析', '转换', '格式']
    matched_data = [kw for kw in data_keywords if kw in req.name or kw in desc_text]
    if matched_data:
        context_hints.append(f"检测到数据处理相关关键词({', '.join(matched_data)})，可能涉及数据处理领域，请重点关注边界条件和异常场景")

    # 检测是否涉及网络/通信（辅助提示）
    network_keywords = ['网络', '协议', '通信', '连接', '传输', '请求', '响应']
    matched_network = [kw for kw in network_keywords if kw in req.name or kw in desc_text]
    if matched_network:
        context_hints.append(f"检测到网络通信相关关键词({', '.join(matched_network)})，可能涉及网络通信领域，请重点关注安全性需求和性能需求")

    # 检测是否涉及用户交互（辅助提示）
    ui_keywords = ['界面', '页面', '交互', '显示', '输入', '操作', '用户']
    matched_ui = [kw for kw in ui_keywords if kw in req.name or kw in desc_text]
    if matched_ui:
        context_hints.append(f"检测到用户交互相关关键词({', '.join(matched_ui)})，可能涉及用户交互领域，请重点关注兼容性需求和异常场景")

    # 检测是否涉及安全（辅助提示）
    security_keywords = ['认证', '授权', '权限', '加密', '登录', '密码', '安全']
    matched_security = [kw for kw in security_keywords if kw in req.name or kw in desc_text]
    if matched_security:
        context_hints.append(f"检测到安全相关关键词({', '.join(matched_security)})，可能涉及安全领域，请重点关注安全性需求")

    return {
        "requirement_id": str(req.id),
        "requirement_name": req.name,
        "requirement_desc": desc_text[:1000] if desc_text else "",
        "requirement_criteria": criteria_text[:500] if criteria_text else "",
        "product_name": req.product.name if req.product else "",
        "module_name": req.module.name if req.module else "",
        "context_hints": context_hints,
        "objective_metrics": {
            "has_desc": bool(desc_text and len(desc_text.strip()) > 10),
            "has_criteria": bool(criteria_text and len(criteria_text.strip()) > 10),
            "desc_length": len(desc_text),
            "criteria_count": len([l for l in criteria_text.split('\n') if l.strip()]) if criteria_text else 0,
        },
    }
