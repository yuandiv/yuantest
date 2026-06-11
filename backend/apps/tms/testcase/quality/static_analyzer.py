# -*- coding: utf-8 -*-
"""
L2 静态分析器
加权规则检查：断言、安全、最佳实践、命名
"""

import re


# Pytest 静态分析规则
PYTEST_RULES = [
    {
        "name": "has_assertion",
        "description": "包含断言",
        "weight": 20,
        "check": lambda s: bool(re.search(r'\bassert\s', s)),
    },
    {
        "name": "no_hardcoded_secrets",
        "description": "无硬编码密钥",
        "weight": 15,
        "check": lambda s: not bool(re.search(r'(password|secret|api_key|token)\s*=\s*["\'][^"\']+["\']', s, re.IGNORECASE)),
    },
    {
        "name": "uses_framework_client",
        "description": "使用框架 ApiClient",
        "weight": 10,
        "check": lambda s: bool(re.search(r'ApiClient|api_client', s)),
    },
    {
        "name": "env_var_for_config",
        "description": "使用环境变量",
        "weight": 10,
        "check": lambda s: bool(re.search(r'os\.getenv|Config\(\)', s)),
    },
    {
        "name": "has_error_message_in_assert",
        "description": "断言含错误信息",
        "weight": 10,
        "check": lambda s: bool(re.search(r'assert\s+.*[,"]', s)),
    },
    {
        "name": "proper_fixture_usage",
        "description": "合理使用 fixture",
        "weight": 10,
        "check": lambda s: bool(re.search(r'@pytest\.fixture|conftest', s)) or not bool(re.search(r'setUp|setUpClass', s)),
    },
    {
        "name": "no_global_mutable_state",
        "description": "无全局可变状态",
        "weight": 10,
        "check": lambda s: not bool(re.search(r'^[A-Z_]+\s*=\s*\[|^global\s', s, re.MULTILINE)),
    },
    {
        "name": "has_docstring",
        "description": "包含文档字符串",
        "weight": 5,
        "check": lambda s: bool(re.search(r'""".*?"""', s, re.DOTALL)) or bool(re.search(r"'''.*?'''", s, re.DOTALL)),
    },
    {
        "name": "no_sleep_without_reason",
        "description": "无无意义 sleep",
        "weight": 5,
        "check": lambda s: not bool(re.search(r'time\.sleep\(\d+\)', s)) or bool(re.search(r'#.*等待.*time\.sleep', s)),
    },
    {
        "name": "follows_naming_convention",
        "description": "遵循命名规范",
        "weight": 5,
        "check": lambda s: bool(re.search(r'def test_', s)),
    },
]

# Playwright 静态分析规则
PLAYWRIGHT_RULES = [
    {
        "name": "has_expect",
        "description": "包含 expect 断言",
        "weight": 20,
        "check": lambda s: bool(re.search(r'expect\(', s)),
    },
    {
        "name": "no_hardcoded_secrets",
        "description": "无硬编码密钥",
        "weight": 15,
        "check": lambda s: not bool(re.search(r'(password|secret|api_key|token)\s*[=:]\s*["\'][^"\']+["\']', s, re.IGNORECASE)),
    },
    {
        "name": "no_hardcoded_wait",
        "description": "无硬编码等待",
        "weight": 15,
        "check": lambda s: not bool(re.search(r'waitForTimeout', s)),
    },
    {
        "name": "uses_page_object",
        "description": "使用 Page Object",
        "weight": 15,
        "check": lambda s: bool(re.search(r'BasePage|Page\s+Object|page\s*=\s*new\s+\w+Page', s)),
    },
    {
        "name": "uses_data_testid",
        "description": "优先 data-testid 选择器",
        "weight": 10,
        "check": lambda s: bool(re.search(r'data-testid|getByTestId|getByRole', s)),
    },
    {
        "name": "proper_test_structure",
        "description": "使用 test.describe 组织",
        "weight": 10,
        "check": lambda s: bool(re.search(r'test\.describe|test\(', s)),
    },
    {
        "name": "env_var_for_config",
        "description": "使用环境变量",
        "weight": 10,
        "check": lambda s: bool(re.search(r'process\.env', s)),
    },
    {
        "name": "has_error_context",
        "description": "断言含上下文",
        "weight": 5,
        "check": lambda s: bool(re.search(r'expect\(.*\)\.\w+\(', s)),
    },
]


class StaticAnalyzer:
    """L2 静态分析 — 加权规则评分"""

    def __init__(self, framework_type="pytest"):
        self.framework_type = framework_type
        self.rules = PLAYWRIGHT_RULES if framework_type == "playwright" else PYTEST_RULES

    def check(self, script_content, testcase_data=None):
        """执行静态分析

        Returns:
            dict: {
                "layer": "L2",
                "name": "静态分析",
                "passed": bool (score >= 60),
                "blocking": False,
                "score": int (0-100),
                "details": [{"rule": str, "description": str, "weight": int, "passed": bool}],
            }
        """
        details = []
        total_weight = sum(r["weight"] for r in self.rules)
        earned_weight = 0

        for rule in self.rules:
            try:
                rule_passed = rule["check"](script_content)
            except Exception:
                rule_passed = False

            details.append({
                "rule": rule["name"],
                "description": rule["description"],
                "weight": rule["weight"],
                "passed": rule_passed,
            })
            if rule_passed:
                earned_weight += rule["weight"]

        score = int((earned_weight / total_weight) * 100) if total_weight > 0 else 0
        passed = score >= 60

        return {
            "layer": "L2",
            "name": "静态分析",
            "passed": passed,
            "blocking": False,
            "score": score,
            "details": details,
        }
