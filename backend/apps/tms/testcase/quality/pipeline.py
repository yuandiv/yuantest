# -*- coding: utf-8 -*-
"""
质量检查管道
编排 L1-L4 四层检查，计算综合评分
"""

from .syntax_checker import SyntaxChecker
from .static_analyzer import StaticAnalyzer
from .semantic_validator import SemanticValidator


class QualityPipeline:
    """脚本质量检查管道

    四层检查：
    L1 语法检查 — 必须通过，否则终止（权重 30%）
    L2 静态分析 — 加权规则评分（权重 40%）
    L3 语义校验 — 步骤覆盖度（权重 30%）
    L4 试运行 — 可选，按需触发
    """

    def __init__(self, framework_type="pytest", enable_dry_run=False):
        self.framework_type = framework_type
        self.enable_dry_run = enable_dry_run
        self.checkers = [
            SyntaxChecker(framework_type),      # L1
            StaticAnalyzer(framework_type),      # L2
            SemanticValidator(framework_type),   # L3
        ]
        if enable_dry_run:
            from .dry_runner import DryRunner
            self.checkers.append(DryRunner(framework_type))  # L4

    def run(self, script_content, testcase_data=None):
        """执行质量检查管道

        Args:
            script_content: 脚本内容
            testcase_data: 用例数据（用于语义校验）

        Returns:
            dict: {
                "passed": bool,
                "overall_score": int (0-100),
                "quality_level": str,
                "layers": [dict],
                "suggestions": [str],
            }
        """
        results = {
            "passed": True,
            "overall_score": 0,
            "quality_level": "不合格",
            "layers": [],
            "suggestions": [],
        }

        for checker in self.checkers:
            layer_result = checker.check(script_content, testcase_data)
            results["layers"].append(layer_result)

            # 如果某层不通过且是 blocking，终止管道
            if not layer_result["passed"] and layer_result.get("blocking", False):
                results["passed"] = False
                break

        # 计算综合评分
        if results["passed"]:
            results["overall_score"] = self._calculate_score(results["layers"])
            results["quality_level"] = self._get_quality_level(results["overall_score"])

            # 低于 60 分也算不通过
            if results["overall_score"] < 60:
                results["passed"] = False
        else:
            # 有 blocking 层不通过时，从已有层计算部分分数
            results["overall_score"] = self._calculate_score(results["layers"])

        # 生成改进建议
        results["suggestions"] = self._generate_suggestions(results["layers"])

        return results

    def _calculate_score(self, layers):
        """计算综合评分

        L1 语法: 30% (通过=100, 不通过=0)
        L2 静态: 40% (0-100)
        L3 语义: 30% (0-100)
        """
        weights = {"L1": 0.30, "L2": 0.40, "L3": 0.30}
        total_score = 0
        total_weight = 0

        for layer in layers:
            layer_name = layer.get("layer", "")
            weight = weights.get(layer_name, 0)
            if weight > 0:
                total_score += layer.get("score", 0) * weight
                total_weight += weight

        if total_weight == 0:
            return 0

        return int(total_score / total_weight)

    def _get_quality_level(self, score):
        """根据评分获取质量等级"""
        if score >= 90:
            return "优秀"
        elif score >= 75:
            return "良好"
        elif score >= 60:
            return "合格"
        else:
            return "不合格"

    def _generate_suggestions(self, layers):
        """根据检查结果生成改进建议"""
        suggestions = []

        for layer in layers:
            if not layer["passed"]:
                if layer["layer"] == "L1":
                    for error in layer.get("errors", []):
                        suggestions.append(f"[语法] {error}")
                elif layer["layer"] == "L2":
                    for detail in layer.get("details", []):
                        if not detail["passed"]:
                            suggestions.append(f"[静态] {detail['description']} — 建议修复（权重 {detail['weight']}）")
                elif layer["layer"] == "L3":
                    if layer.get("missing_steps"):
                        suggestions.append(f"[语义] 未覆盖步骤: {layer['missing_steps']}")
                    if not layer.get("has_precondition_handling", True):
                        suggestions.append("[语义] 建议处理前置条件")
                elif layer["layer"] == "L4":
                    if layer.get("error"):
                        suggestions.append(f"[试运行] {layer['error']}")

        return suggestions
