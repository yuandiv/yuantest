# -*- coding: utf-8 -*-
"""
测试用例集量化评估器
对齐 ISO 29119 / IEEE 829 / ISTQB 标准
仅评估生成时可计算的指标，运行时指标留给测试执行系统
"""

import re
import logging
from .quality_standard import get_enabled_metrics, get_enabled_methodologies, get_quality_standard

logger = logging.getLogger(__name__)


class CaseSetEvaluator:
    """测试用例集量化评估器"""

    def __init__(self, design_id: str):
        self.design_id = design_id
        self.metrics_config = get_enabled_metrics()
        self.methodologies = get_enabled_methodologies()
        self.standard = get_quality_standard()

    def _get_cases(self) -> list:
        """获取与该设计关联的测试用例"""
        from apps.tms.testcase.models import TestCase
        from apps.tms.testdesign.models import TestDesign

        try:
            design = TestDesign.objects.filter(id=self.design_id).first()
            if not design:
                return []

            # 优先通过设计关联的需求过滤用例
            design_reqs = design.reqs if design.reqs else []
            if design_reqs:
                # 通过 reqs M2M 反向查询关联的用例
                cases = list(
                    TestCase.objects.filter(
                        product_id=design.product_id,
                        reqs__id__in=design_reqs,
                    ).distinct().values(
                        "id", "name", "description", "precondition", "steps",
                        "level", "type", "reqs",
                    )
                )
            else:
                # 无关联需求时，回退到产品级查询
                cases = list(
                    TestCase.objects.filter(product_id=design.product_id).values(
                        "id", "name", "description", "precondition", "steps",
                        "level", "type", "reqs",
                    )
                )
            return cases
        except Exception as e:
            logger.error(f"获取测试用例失败: {e}")
            return []

    def evaluate(self) -> dict:
        """执行评估，返回报告"""
        cases = self._get_cases()
        report = {
            "total_cases": len(cases),
            "scores": {},
            "overall_score": 0.0,
            "details": {},
            "suggestions": [],
            "methodologies": [m["id"] for m in self.methodologies],
        }

        if not cases:
            report["suggestions"].append("未找到关联的测试用例，请先生成用例")
            return report

        # 逐指标评估
        for metric_key, metric_config in self.metrics_config.items():
            try:
                score, detail = self._evaluate_metric(metric_key, cases, metric_config)
                report["scores"][metric_key] = round(score, 4)
                report["details"][metric_key] = detail
            except Exception as e:
                report["scores"][metric_key] = 0.0
                report["details"][metric_key] = {"error": str(e)}

        # 加权总分
        total_weight = sum(v.get("weight", 0) for v in self.metrics_config.values())
        if total_weight > 0:
            report["overall_score"] = round(
                sum(
                    report["scores"].get(k, 0) * self.metrics_config[k].get("weight", 0)
                    for k in report["scores"]
                ) / total_weight,
                4,
            )

        # 生成改进建议
        report["suggestions"] = self._generate_suggestions(report)

        return report

    def _evaluate_metric(self, metric_key: str, cases: list, config: dict) -> tuple:
        """评估单个指标，返回 (分数, 详情)"""
        evaluator_map = {
            "correctness": self._eval_correctness,
            "assertion_richness": self._eval_assertion_richness,
            "requirement_coverage": self._eval_requirement_coverage,
            "methodology_coverage": self._eval_methodology_coverage,
            "case_effectiveness": self._eval_case_effectiveness,
            "standardization": self._eval_standardization,
            "runtime_pass_rate": self._eval_runtime_pass_rate,
            "defect_detection_rate": self._eval_defect_detection_rate,
        }
        evaluator = evaluator_map.get(metric_key)
        if evaluator:
            return evaluator(cases, config)
        return 0.0, {"skipped": True}

    def _eval_correctness(self, cases: list, config: dict) -> tuple:
        """用例正确性：名称/步骤/预期结果完整非空的比例"""
        total = len(cases)
        correct = 0
        issues = []

        for case in cases:
            is_correct = True
            if not case.get("name") or not case["name"].strip():
                is_correct = False
                issues.append(f"用例 {case.get('id', '?')} 名称缺失")
            if not case.get("steps"):
                is_correct = False
                issues.append(f"用例 {case.get('id', '?')} 步骤缺失")
            else:
                for step in case["steps"]:
                    if not step.get("step") or not step.get("exp"):
                        is_correct = False
                        issues.append(f"用例 {case.get('id', '?')} 步骤不完整")
                        break
            if is_correct:
                correct += 1

        score = correct / total if total > 0 else 0
        detail = {
            "correct_count": correct,
            "total_count": total,
            "issues": issues[:10],  # 最多显示10条
        }
        return score, detail

    def _eval_assertion_richness(self, cases: list, config: dict) -> tuple:
        """断言丰富度：平均每用例的预期结果数量"""
        total_assertions = 0
        total = len(cases)
        distribution = {"0": 0, "1-3": 0, "4-6": 0, "7+": 0}

        for case in cases:
            steps = case.get("steps", [])
            assertion_count = sum(1 for s in steps if s.get("exp"))
            total_assertions += assertion_count

            if assertion_count == 0:
                distribution["0"] += 1
            elif assertion_count <= 3:
                distribution["1-3"] += 1
            elif assertion_count <= 6:
                distribution["4-6"] += 1
            else:
                distribution["7+"] += 1

        avg = total_assertions / total if total > 0 else 0
        baseline = config.get("baseline", 4.0)
        # 分数 = min(avg / baseline, 1.0)
        score = min(avg / baseline, 1.0) if baseline > 0 else 0

        detail = {
            "avg_assertions": round(avg, 2),
            "baseline": baseline,
            "distribution": distribution,
        }
        return score, detail

    def _eval_requirement_coverage(self, cases: list, config: dict) -> tuple:
        """需求覆盖率：关联需求的用例覆盖比例"""
        from apps.tms.testdesign.models import TestDesign

        try:
            design = TestDesign.objects.filter(id=self.design_id).first()
            if not design or not design.reqs:
                return 0.0, {"note": "设计未关联需求"}

            requirement_ids = set(design.reqs)
            if not requirement_ids:
                return 0.0, {"note": "需求列表为空"}

            # 检查用例是否关联了需求
            covered_reqs = set()
            for case in cases:
                case_reqs = case.get("reqs", [])
                if case_reqs:
                    for req in case_reqs:
                        req_id = str(req) if req else None
                        if req_id in requirement_ids:
                            covered_reqs.add(req_id)

            # 也通过用例名称中的需求关键词间接判断
            from apps.pms.requirement.models import Requirement
            for req_id in requirement_ids:
                try:
                    req = Requirement.objects.filter(id=req_id).values("name").first()
                    if req and req["name"]:
                        for case in cases:
                            if req["name"] in case.get("name", ""):
                                covered_reqs.add(str(req_id))
                                break
                except Exception:
                    pass

            coverage = len(covered_reqs) / len(requirement_ids) if requirement_ids else 0
            detail = {
                "total_requirements": len(requirement_ids),
                "covered_requirements": len(covered_reqs),
                "uncovered": list(requirement_ids - covered_reqs)[:10],
            }
            return coverage, detail

        except Exception as e:
            return 0.0, {"error": str(e)}

    def _eval_methodology_coverage(self, cases: list, config: dict) -> tuple:
        """方法论覆盖度：命名前缀覆盖的方法论比例"""
        if not self.methodologies:
            return 1.0, {"note": "无启用的方法论"}

        prefix_set = set()
        for m in self.methodologies:
            prefix = m.get("prefix", "")
            if prefix:
                prefix_set.add(prefix.upper())

        # 检查用例名称中是否包含方法论前缀
        covered_prefixes = set()
        for case in cases:
            name = case.get("name", "").upper()
            for prefix in prefix_set:
                if name.startswith(prefix + "-") or name.startswith(prefix + "_"):
                    covered_prefixes.add(prefix)

        coverage = len(covered_prefixes) / len(prefix_set) if prefix_set else 1.0
        detail = {
            "enabled_methodologies": [m["id"] for m in self.methodologies],
            "covered_prefixes": list(covered_prefixes),
            "uncovered_prefixes": list(prefix_set - covered_prefixes),
        }
        return coverage, detail

    def _eval_case_effectiveness(self, cases: list, config: dict) -> tuple:
        """用例有效率：非空步骤+非冗余名称的比例"""
        total = len(cases)
        effective = 0
        seen_names = set()
        duplicate_count = 0

        for case in cases:
            is_effective = True

            # 检查步骤非空
            steps = case.get("steps", [])
            if not steps:
                is_effective = False

            # 检查名称非冗余
            name = case.get("name", "").strip()
            if name in seen_names:
                is_effective = False
                duplicate_count += 1
            seen_names.add(name)

            if is_effective:
                effective += 1

        score = effective / total if total > 0 else 0
        detail = {
            "effective_count": effective,
            "total_count": total,
            "duplicate_count": duplicate_count,
        }
        return score, detail

    def _eval_standardization(self, cases: list, config: dict) -> tuple:
        """资产标准化：符合命名规范的比例"""
        naming = self.standard.get("naming_convention", {})
        prefix_mapping = naming.get("prefix_mapping", {})
        naming_format = naming.get("format", "{prefix}-{test_point}-{description}")

        # 构建正则：前缀-测试点-描述
        valid_prefixes = "|".join(re.escape(v) for v in prefix_mapping.values())
        pattern = re.compile(rf"^({valid_prefixes})-.+-.+$") if valid_prefixes else None

        total = len(cases)
        standardized = 0
        non_standard_examples = []

        for case in cases:
            name = case.get("name", "").strip()
            if pattern and pattern.match(name):
                standardized += 1
            elif not pattern and name:
                # 无前缀映射时，只检查名称非空
                standardized += 1
            else:
                if len(non_standard_examples) < 10:
                    non_standard_examples.append(name)

        score = standardized / total if total > 0 else 0
        detail = {
            "standardized_count": standardized,
            "total_count": total,
            "naming_format": naming_format,
            "non_standard_examples": non_standard_examples,
        }
        return score, detail

    def _eval_runtime_pass_rate(self, cases: list, config: dict) -> tuple:
        """运行时通过率：从JobLog统计用例历史通过率

        Args:
            cases: 用例数据列表
            config: 指标配置

        Returns:
            tuple: (分数, 详情)
        """
        try:
            from apps.tms.job.models import JobLog

            total = len(cases)
            if total == 0:
                return 0.0, {"note": "无测试用例"}

            pass_count = 0
            never_executed = 0
            case_pass_rates = {}

            for case in cases:
                case_id = case.get("id")
                if not case_id:
                    continue

                logs = JobLog.objects.filter(testcase_id=case_id)
                log_count = logs.count()

                if log_count == 0:
                    never_executed += 1
                    case_pass_rates[str(case_id)] = {"executed": 0, "pass_rate": None}
                    continue

                # 统计通过次数
                passed = logs.filter(detail__in=["0", "PASS", "pass"]).count()
                rate = passed / log_count
                case_pass_rates[str(case_id)] = {
                    "executed": log_count,
                    "pass_rate": round(rate, 2),
                }
                if rate >= 0.8:
                    pass_count += 1

            # 分数：通过率>=80%的用例占比
            score = pass_count / total if total > 0 else 0
            detail = {
                "total_cases": total,
                "high_pass_rate_count": pass_count,
                "never_executed_count": never_executed,
                "sample_rates": dict(list(case_pass_rates.items())[:10]),
            }
            return score, detail

        except Exception as e:
            return 0.0, {"error": str(e)}

    def _eval_defect_detection_rate(self, cases: list, config: dict) -> tuple:
        """缺陷发现率：从Bug关联统计用例的缺陷发现率

        Args:
            cases: 用例数据列表
            config: 指标配置

        Returns:
            tuple: (分数, 详情)
        """
        try:
            from apps.tms.bug.models import Bug

            total = len(cases)
            if total == 0:
                return 0.0, {"note": "无测试用例"}

            found_bugs_count = 0
            case_bug_counts = {}

            for case in cases:
                case_id = case.get("id")
                if not case_id:
                    continue

                bug_count = Bug.objects.filter(tcs__id=case_id).count()
                case_bug_counts[str(case_id)] = bug_count

                if bug_count > 0:
                    found_bugs_count += 1

            # 分数：发现缺陷的用例占比（发现缺陷说明用例有效）
            score = found_bugs_count / total if total > 0 else 0
            detail = {
                "total_cases": total,
                "cases_with_bugs": found_bugs_count,
                "cases_without_bugs": total - found_bugs_count,
                "sample_bug_counts": dict(list(case_bug_counts.items())[:10]),
            }
            return score, detail

        except Exception as e:
            return 0.0, {"error": str(e)}

    def _generate_suggestions(self, report: dict) -> list:
        """根据评估结果生成改进建议"""
        suggestions = []
        scores = report.get("scores", {})
        details = report.get("details", {})

        # 正确性建议
        if scores.get("correctness", 1) < 0.95:
            detail = details.get("correctness", {})
            issues = detail.get("issues", [])
            if issues:
                suggestions.append(f"用例正确性不足: {len(issues)} 个用例存在字段缺失或不完整")

        # 断言丰富度建议
        if scores.get("assertion_richness", 1) < 0.8:
            detail = details.get("assertion_richness", {})
            avg = detail.get("avg_assertions", 0)
            suggestions.append(f"断言丰富度偏低(平均{avg}条), 建议每个用例至少4个预期结果")

        # 需求覆盖率建议
        if scores.get("requirement_coverage", 1) < 0.95:
            detail = details.get("requirement_coverage", {})
            uncovered = detail.get("uncovered", [])
            if uncovered:
                suggestions.append(f"需求覆盖率不足: {len(uncovered)} 个需求未被用例覆盖")

        # 方法论覆盖度建议
        if scores.get("methodology_coverage", 1) < 1.0:
            detail = details.get("methodology_coverage", {})
            uncovered = detail.get("uncovered_prefixes", [])
            if uncovered:
                suggestions.append(f"方法论覆盖不足: 缺少 {', '.join(uncovered)} 方法的用例")

        # 用例有效率建议
        if scores.get("case_effectiveness", 1) < 0.7:
            detail = details.get("case_effectiveness", {})
            dup = detail.get("duplicate_count", 0)
            if dup:
                suggestions.append(f"存在 {dup} 个冗余用例, 建议去重")

        # 标准化建议
        if scores.get("standardization", 1) < 0.95:
            detail = details.get("standardization", {})
            examples = detail.get("non_standard_examples", [])
            if examples:
                suggestions.append(
                    f"命名标准化不足, 示例: {', '.join(examples[:3])}. "
                    f"建议遵循格式: {detail.get('naming_format', '')}"
                )

        # 运行时通过率建议
        if scores.get("runtime_pass_rate", 1) < 0.8:
            detail = details.get("runtime_pass_rate", {})
            never_executed = detail.get("never_executed_count", 0)
            if never_executed:
                suggestions.append(f"有 {never_executed} 个用例从未执行过，建议补充执行验证")
            else:
                suggestions.append("部分用例历史通过率偏低，建议检查用例有效性")

        # 缺陷发现率建议
        if scores.get("defect_detection_rate", 1) < 0.3:
            detail = details.get("defect_detection_rate", {})
            without_bugs = detail.get("cases_without_bugs", 0)
            if without_bugs:
                suggestions.append(f"有 {without_bugs} 个用例从未发现过缺陷，建议评估用例覆盖的测试点是否充分")

        if not suggestions:
            suggestions.append("用例集质量良好，所有指标均达到基线标准")

        return suggestions
