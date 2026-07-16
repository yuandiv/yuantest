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
    """从显式需求中挖掘隐含需求（提供客观上下文供 AI 推理）

    升级版：除关键词匹配外，新增非功能性需求推导和需求间依赖关系分析。
    """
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

    # ===== 新增：非功能性需求自动推导 =====
    non_functional_suggestions = _derive_non_functional_requirements(req.name, desc_text, criteria_text)

    # ===== 新增：需求间依赖关系分析 =====
    dependency_analysis = _analyze_requirement_dependencies(req)

    return {
        "requirement_id": str(req.id),
        "requirement_name": req.name,
        "requirement_desc": desc_text[:1000] if desc_text else "",
        "requirement_criteria": criteria_text[:500] if criteria_text else "",
        "product_name": req.product.name if req.product else "",
        "module_name": req.module.name if req.module else "",
        "context_hints": context_hints,
        "non_functional_suggestions": non_functional_suggestions,
        "dependency_analysis": dependency_analysis,
        "objective_metrics": {
            "has_desc": bool(desc_text and len(desc_text.strip()) > 10),
            "has_criteria": bool(criteria_text and len(criteria_text.strip()) > 10),
            "desc_length": len(desc_text),
            "criteria_count": len([l for l in criteria_text.split('\n') if l.strip()]) if criteria_text else 0,
        },
    }


def _derive_non_functional_requirements(name, desc, criteria):
    """基于需求特征推导应补充的非功能性需求维度

    Args:
        name: 需求名称
        desc: 需求描述
        criteria: 验收标准

    Returns:
        list: 非功能性需求建议列表
    """
    suggestions = []
    combined = (name + " " + desc + " " + criteria).lower()

    # 性能需求推导
    performance_indicators = ['批量', '大量', '并发', '实时', '响应', '延迟', '高频', '海量', '快速']
    if any(kw in combined for kw in performance_indicators):
        suggestions.append({
            "dimension": "性能",
            "reason": "需求涉及批量/并发/实时等场景",
            "suggested_requirements": [
                "定义响应时间指标（如接口响应<500ms）",
                "定义并发用户数指标",
                "定义吞吐量指标",
            ],
        })

    # 安全需求推导
    security_indicators = ['登录', '权限', '认证', '授权', '敏感', '个人信息', '密码', '支付', '金融']
    if any(kw in combined for kw in security_indicators):
        suggestions.append({
            "dimension": "安全",
            "reason": "需求涉及认证/授权/敏感数据等场景",
            "suggested_requirements": [
                "定义访问控制策略",
                "定义数据加密要求",
                "定义审计日志要求",
            ],
        })

    # 兼容性需求推导
    compatibility_indicators = ['浏览器', '移动端', '终端', '平台', '设备', '分辨率', '版本', '操作系统']
    if any(kw in combined for kw in compatibility_indicators):
        suggestions.append({
            "dimension": "兼容性",
            "reason": "需求涉及多平台/多设备等场景",
            "suggested_requirements": [
                "定义支持的浏览器/设备列表",
                "定义最低兼容版本要求",
                "定义响应式适配标准",
            ],
        })

    # 可访问性需求推导
    accessibility_indicators = ['无障碍', '辅助', '残障', '老年', '语音', '读屏', '键盘']
    if any(kw in combined for kw in accessibility_indicators):
        suggestions.append({
            "dimension": "可访问性",
            "reason": "需求涉及无障碍/辅助功能场景",
            "suggested_requirements": [
                "遵循WCAG 2.1标准",
                "支持键盘导航",
                "提供屏幕阅读器支持",
            ],
        })

    # 可靠性需求推导
    reliability_indicators = ['7x24', '高可用', '容灾', '备份', '恢复', '故障', '降级']
    if any(kw in combined for kw in reliability_indicators):
        suggestions.append({
            "dimension": "可靠性",
            "reason": "需求涉及高可用/容灾等场景",
            "suggested_requirements": [
                "定义可用性指标（如99.9%）",
                "定义故障恢复时间目标(RTO)",
                "定义数据恢复点目标(RPO)",
            ],
        })

    return suggestions


def _analyze_requirement_dependencies(req):
    """分析需求间的依赖关系

    通过需求名称和描述的语义相似度，发现同产品下需求间的前置/冲突/互补关系。

    Args:
        req: Requirement对象

    Returns:
        dict: 依赖关系分析结果
    """
    from difflib import SequenceMatcher

    dependencies = {"predecessors": [], "related": [], "potentially_conflicting": []}

    if not req.product_id:
        return dependencies

    # 获取同产品下的其他需求
    sibling_reqs = list(
        Requirement.objects.filter(product_id=req.product_id)
        .exclude(id=req.id)
        .values_list('id', 'name', 'desc')[:30]
    )

    desc_text = (req.desc or "").lower()

    for sibling_id, sibling_name, sibling_desc in sibling_reqs:
        sibling_desc_lower = (sibling_desc or "").lower()
        sibling_name_lower = (sibling_name or "").lower()

        # 前置依赖：当前需求描述中提到了其他需求
        if sibling_name_lower and sibling_name_lower in desc_text:
            dependencies["predecessors"].append({
                "requirement_id": str(sibling_id),
                "requirement_name": sibling_name,
                "relation": "前置依赖",
                "reason": f"当前需求描述中提到了'{sibling_name}'",
            })

        # 互补关系：名称或描述有较高相似度
        name_similarity = SequenceMatcher(
            None, req.name.lower(), sibling_name_lower
        ).ratio()
        if name_similarity >= 0.5 and name_similarity < 0.9:
            dependencies["related"].append({
                "requirement_id": str(sibling_id),
                "requirement_name": sibling_name,
                "relation": "互补关联",
                "similarity": round(name_similarity, 2),
            })

        # 潜在冲突：描述中包含互斥关键词
        conflict_pairs = [
            (["公开", "共享", "展示"], ["私密", "隐藏", "保密"]),
            (["允许", "开启", "启用"], ["禁止", "关闭", "禁用"]),
            (["新增", "创建", "添加"], ["删除", "移除", "清除"]),
        ]
        for positive_kws, negative_kws in conflict_pairs:
            req_has_positive = any(kw in desc_text for kw in positive_kws)
            sibling_has_negative = any(kw in sibling_desc_lower for kw in negative_kws)
            req_has_negative = any(kw in desc_text for kw in negative_kws)
            sibling_has_positive = any(kw in sibling_desc_lower for kw in positive_kws)

            if (req_has_positive and sibling_has_negative) or (req_has_negative and sibling_has_positive):
                dependencies["potentially_conflicting"].append({
                    "requirement_id": str(sibling_id),
                    "requirement_name": sibling_name,
                    "relation": "潜在冲突",
                    "reason": "需求描述中存在互斥操作方向",
                })
                break

    return dependencies


def _analyze_requirement_change_impact(args, user=None):
    """分析需求变更对测试资产的影响范围

    当需求关键字段变更时，检索关联的测试设计、测试用例、测试计划，
    返回受影响对象列表和影响等级评估。

    Args:
        args: 包含 requirement_id 和可选的 changed_fields 的字典
        user: 当前用户

    Returns:
        dict: 影响分析报告
    """
    requirement_id = args.get("requirement_id")
    changed_fields = args.get("changed_fields", [])

    Requirement = _get_requirement_model()

    try:
        req = Requirement.objects.select_related('product', 'module').get(id=requirement_id)
    except Requirement.DoesNotExist:
        return {"error": f"未找到需求: {requirement_id}"}

    # 如果未指定变更字段，分析所有关键字段
    if not changed_fields:
        changed_fields = ["name", "desc", "criteria", "priority"]

    # 评估变更影响等级
    high_impact_fields = {"name", "desc", "criteria"}
    medium_impact_fields = {"priority", "classify", "origin"}
    low_impact_fields = {"module", "version", "owner"}

    impact_level = "low"
    for field in changed_fields:
        if field in high_impact_fields:
            impact_level = "high"
            break
        elif field in medium_impact_fields and impact_level != "high":
            impact_level = "medium"

    # 检索受影响的测试设计
    affected_designs = []
    from apps.tms.testdesign.models import TestDesign
    designs = TestDesign.objects.filter(
        product_id=req.product_id, reqs__contains=str(req.id)
    ) if req.product_id else TestDesign.objects.none()
    for design in designs.values("id", "name", "design_source"):
        affected_designs.append({
            "id": str(design["id"]),
            "name": design["name"],
            "source": design["design_source"],
            "action": "需评审并可能重新生成" if impact_level == "high" else "建议检查一致性",
        })

    # 检索受影响的测试用例
    affected_testcases = []
    testcases = req.testcase_set.all()
    for tc in testcases.values("id", "name", "number"):
        affected_testcases.append({
            "id": str(tc["id"]),
            "name": tc["name"],
            "number": tc["number"],
            "action": "需检查步骤和预期结果是否匹配" if impact_level == "high" else "建议确认一致性",
        })

    # 检索受影响的测试计划
    affected_plans = []
    from apps.tms.testplan.models import TestPlan
    plans = TestPlan.objects.filter(requirements__id=req.id)
    for plan in plans.values("id", "name"):
        affected_plans.append({
            "id": str(plan["id"]),
            "name": plan["name"],
            "action": "需评估是否需调整用例范围" if impact_level == "high" else "建议确认",
        })

    return {
        "requirement_id": str(req.id),
        "requirement_name": req.name,
        "changed_fields": changed_fields,
        "impact_level": impact_level,
        "affected_designs_count": len(affected_designs),
        "affected_testcases_count": len(affected_testcases),
        "affected_plans_count": len(affected_plans),
        "affected_designs": affected_designs[:20],
        "affected_testcases": affected_testcases[:20],
        "affected_plans": affected_plans[:10],
        "recommendations": _generate_change_recommendations(
            impact_level, changed_fields, len(affected_designs),
            len(affected_testcases), len(affected_plans)
        ),
    }


def _generate_change_recommendations(impact_level, changed_fields, designs_count, testcases_count, plans_count):
    """根据变更影响生成推荐操作

    Args:
        impact_level: 影响等级(high/medium/low)
        changed_fields: 变更字段列表
        designs_count: 受影响设计数
        testcases_count: 受影响用例数
        plans_count: 受影响计划数

    Returns:
        list: 推荐操作列表
    """
    recommendations = []

    if impact_level == "high":
        recommendations.append("需求核心字段变更，建议对关联的所有测试资产进行全面评审")
        if "criteria" in changed_fields and testcases_count > 0:
            recommendations.append("验收标准已变更，需检查所有关联用例的预期结果是否仍符合新标准")
        if "desc" in changed_fields and designs_count > 0:
            recommendations.append("需求描述已变更，建议重新生成或更新关联的测试设计")
    elif impact_level == "medium":
        recommendations.append("需求属性变更，建议检查关联测试资产是否需要相应调整")
    else:
        recommendations.append("需求辅助信息变更，对测试资产影响较小，建议确认即可")

    if plans_count > 0 and impact_level in ("high", "medium"):
        recommendations.append(f"有{plans_count}个测试计划关联此需求，需评估是否需要调整计划范围")

    return recommendations
