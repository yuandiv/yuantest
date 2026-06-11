# -*- coding: utf-8 -*-
"""
质量标准模板模块
支持企业自定义质量标准，适应标准变化
对齐 ISTQB CTFL v4.0 / ISO 29119 / IEEE 829 / PMP
"""

import copy
from .models import AiQualityStandard

DEFAULT_QUALITY_STANDARD = {
    "name": "默认质量标准（ISTQB/ISO 29119）",
    "version": "1.0",
    "description": "对齐 ISTQB CTFL v4.0 / ISO 29119 / IEEE 829 / PMP",
    "methodologies": [
        {
            "id": "equivalence_partition",
            "name": "等价类划分",
            "name_en": "Equivalence Partitioning",
            "prefix": "EP",
            "category": "specification_based",
            "istqb_ref": "4.2.1",
            "iso_ref": "ISO 29119-4 5.2.2",
            "order": 1,
            "enabled": True,
            "definition": "将输入或输出域划分为若干等价类，从每个等价类中选取一个代表值进行测试",
            "guidance": [
                "从需求中提取所有输入项",
                "对每个输入项划分有效等价类和无效等价类",
                "识别隐含等价类：空值、null、特殊字符等",
                "为每个等价类指定一个代表性测试值",
            ],
            "case_strategy": "每个等价类生成1个用例",
        },
        {
            "id": "boundary_value",
            "name": "边界值分析",
            "name_en": "Boundary Value Analysis",
            "prefix": "BVA",
            "category": "specification_based",
            "istqb_ref": "4.2.2",
            "iso_ref": "ISO 29119-4 5.2.3",
            "order": 2,
            "enabled": True,
            "definition": "在等价类划分的基础上，重点测试等价类边界及其附近的值",
            "guidance": [
                "对数值型等价类确定边界值（min-1, min, max, max+1）",
                "对字符串长度确定边界（空串, 最小长度, 最大长度, 超长）",
                "对集合/数组确定边界（空集, 单元素, 满元素, 超限）",
            ],
            "case_strategy": "每个边界条件生成1个用例",
        },
        {
            "id": "decision_table",
            "name": "判定表测试",
            "name_en": "Decision Table Testing",
            "prefix": "DT",
            "category": "specification_based",
            "istqb_ref": "4.2.3",
            "iso_ref": "ISO 29119-4 5.2.4",
            "order": 3,
            "enabled": True,
            "definition": "当系统行为取决于多个条件的组合时，使用判定表列出所有条件组合及对应的动作",
            "guidance": [
                "识别影响系统行为的业务条件",
                "列出所有条件的真/假组合",
                "确定每种组合下系统的预期行为",
                "为每种组合设计测试点",
            ],
            "case_strategy": "每个条件组合生成1个用例",
        },
        {
            "id": "state_transition",
            "name": "状态转换测试",
            "name_en": "State Transition Testing",
            "prefix": "ST",
            "category": "specification_based",
            "istqb_ref": "4.2.4",
            "iso_ref": "ISO 29119-4 5.2.5",
            "order": 4,
            "enabled": True,
            "definition": "当系统或对象具有明确的状态，且在事件触发下发生状态转换时，测试所有合法转换和非法转换",
            "guidance": [
                "识别系统中的关键对象及其可能的状态",
                "识别触发状态转换的事件/条件",
                "绘制状态转换关系（合法+非法）",
                "为每个合法转换设计正向用例",
                "为每个非法转换设计反向用例",
            ],
            "case_strategy": "每个合法转换生成1个正向用例，每个非法转换生成1个反向用例",
        },
        {
            "id": "error_guessing",
            "name": "错误推测法",
            "name_en": "Error Guessing",
            "prefix": "EG",
            "category": "experience_based",
            "istqb_ref": "4.4.1",
            "iso_ref": "ISO 29119-4 5.4",
            "order": 5,
            "enabled": True,
            "definition": "基于测试人员的经验，推测系统中可能存在的缺陷类型，补充前4个Phase未覆盖的异常场景",
            "guidance": [
                "回顾前4个Phase已覆盖的测试点",
                "按经验分类推测遗漏的异常场景（并发/网络/安全/兼容/性能）",
                "补充前4个Phase未覆盖的测试点",
            ],
            "case_strategy": "每个异常场景生成1个用例",
        },
    ],
    "metrics": {
        "correctness": {
            "name": "用例正确性",
            "description": "预期结果与需求文档完全匹配的比例",
            "baseline": 0.95,
            "weight": 0.25,
            "category": "quality",
            "standard_ref": "ISO 29119-1 §6 / IEEE 829 §4",
            "enabled": True,
        },
        "assertion_richness": {
            "name": "断言丰富度",
            "description": "每个用例中断言(预期结果)的数量",
            "baseline": 4.0,
            "weight": 0.15,
            "category": "quality",
            "standard_ref": "IEEE 829 §4.3",
            "enabled": True,
        },
        "requirement_coverage": {
            "name": "需求覆盖率",
            "description": "生成的用例覆盖核心需求的比例",
            "baseline": 0.95,
            "weight": 0.20,
            "category": "effectiveness",
            "standard_ref": "ISO 29119-1 §6.2 / ISO 29119-4 §6.2",
            "enabled": True,
        },
        "methodology_coverage": {
            "name": "方法论覆盖度",
            "description": "启用的测试设计技术覆盖程度",
            "baseline": 1.0,
            "weight": 0.15,
            "category": "effectiveness",
            "standard_ref": "ISO 29119-4 §5 / ISTQB §4",
            "enabled": True,
        },
        "case_effectiveness": {
            "name": "用例有效率",
            "description": "可执行、无冗余且有效的用例比例",
            "baseline": 0.70,
            "weight": 0.10,
            "category": "effectiveness",
            "standard_ref": "ISO 29119-1 §6",
            "enabled": True,
        },
        "standardization": {
            "name": "资产标准化",
            "description": "遵循IEEE 829模板的比例",
            "baseline": 0.95,
            "weight": 0.15,
            "category": "reliability",
            "standard_ref": "ISO 29119-3 / IEEE 829",
            "enabled": True,
        },
    },
    "naming_convention": {
        "prefix_mapping": {
            "equivalence_partition": "EP",
            "boundary_value": "BVA",
            "decision_table": "DT",
            "state_transition": "ST",
            "error_guessing": "EG",
        },
        "format": "{prefix}-{test_point}-{description}",
    },
    "priority_matrix": {
        "P0": {"description": "阻塞性/关键路径", "risk": "影响大×概率高"},
        "P1": {"description": "重要功能", "risk": "影响大×概率低"},
        "P2": {"description": "一般功能", "risk": "影响小×概率高"},
        "P3": {"description": "次要/边缘场景", "risk": "影响小×概率低"},
    },
}


def get_quality_standard() -> dict:
    """获取当前生效的质量标准配置"""
    active = AiQualityStandard.objects.filter(is_active=True).first()
    if active and active.config:
        return active.config if isinstance(active.config, dict) else active.config
    return copy.deepcopy(DEFAULT_QUALITY_STANDARD)


def save_quality_standard(standard: dict, name: str = None, version: str = None) -> AiQualityStandard:
    """保存质量标准配置（停用其他标准，启用新标准）"""
    AiQualityStandard.objects.filter(is_active=True).update(is_active=False)
    obj = AiQualityStandard.objects.create(
        name=name or standard.get("name", "自定义质量标准"),
        version=version or standard.get("version", "1.0"),
        description=standard.get("description", ""),
        is_active=True,
        config=standard,
    )
    return obj


def get_enabled_methodologies() -> list:
    """获取启用的方法论列表（按order排序）"""
    standard = get_quality_standard()
    methods = standard.get("methodologies", [])
    return sorted(
        [m for m in methods if m.get("enabled", True)],
        key=lambda x: x.get("order", 99),
    )


def get_enabled_metrics() -> dict:
    """获取启用的评估指标"""
    standard = get_quality_standard()
    metrics = standard.get("metrics", {})
    return {k: v for k, v in metrics.items() if v.get("enabled", True)}
