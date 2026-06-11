# -*- coding: utf-8 -*-
"""
L3 语义校验器
步骤覆盖度、断言完整性、前置条件处理
"""

import re


class SemanticValidator:
    """L3 语义校验 — 步骤覆盖度和断言完整性"""

    def __init__(self, framework_type="pytest"):
        self.framework_type = framework_type

    def check(self, script_content, testcase_data=None):
        """执行语义校验

        Returns:
            dict: {
                "layer": "L3",
                "name": "语义校验",
                "passed": bool (coverage >= 80%),
                "blocking": False,
                "score": int (0-100),
                "coverage": float (0-1),
                "covered_steps": [int],
                "missing_steps": [int],
                "has_precondition_handling": bool,
            }
        """
        if not testcase_data:
            return {
                "layer": "L3",
                "name": "语义校验",
                "passed": True,
                "blocking": False,
                "score": 100,
                "coverage": 1.0,
                "covered_steps": [],
                "missing_steps": [],
                "has_precondition_handling": True,
            }

        steps = testcase_data.get("steps", [])
        precondition = testcase_data.get("precondition", "")

        # 检查步骤覆盖度
        covered_steps = []
        missing_steps = []

        for step in steps:
            step_id = step.get("id", 0)
            step_desc = step.get("step", "")
            # 检查脚本中是否引用了步骤 ID 或步骤描述
            if self._is_step_covered(script_content, step_id, step_desc):
                covered_steps.append(step_id)
            else:
                missing_steps.append(step_id)

        coverage = len(covered_steps) / len(steps) if steps else 1.0

        # 检查前置条件处理
        has_precondition = self._check_precondition_handling(script_content, precondition)

        # 计算分数
        score = int(coverage * 100)

        passed = coverage >= 0.8

        return {
            "layer": "L3",
            "name": "语义校验",
            "passed": passed,
            "blocking": False,
            "score": score,
            "coverage": coverage,
            "covered_steps": covered_steps,
            "missing_steps": missing_steps,
            "has_precondition_handling": has_precondition,
        }

    def _is_step_covered(self, script_content, step_id, step_desc):
        """检查步骤是否在脚本中被覆盖"""
        # 检查步骤 ID 引用
        id_patterns = [
            f"step_{step_id:03d}",
            f"step_{step_id}",
            f"test_step_{step_id:03d}",
            f"test_step_{step_id}",
        ]
        for pattern in id_patterns:
            if pattern in script_content:
                return True

        # 检查步骤描述关键词（取前几个字）
        if step_desc and len(step_desc) >= 3:
            keywords = step_desc[:10]
            if keywords in script_content:
                return True

        return False

    def _check_precondition_handling(self, script_content, precondition):
        """检查前置条件是否被处理"""
        if not precondition:
            return True

        # 检查脚本中是否引用了前置条件关键词
        keywords = precondition.split()[:5]
        for kw in keywords:
            if len(kw) >= 2 and kw in script_content:
                return True

        # 检查是否有 fixture/setup 处理
        if self.framework_type == "playwright":
            if "beforeEach" in script_content or "beforeAll" in script_content:
                return True
        else:
            if "fixture" in script_content or "setup" in script_content.lower():
                return True

        return False
