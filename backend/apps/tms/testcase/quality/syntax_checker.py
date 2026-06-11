# -*- coding: utf-8 -*-
"""
L1 语法检查器
Python: ast.parse
TypeScript: 基础结构检查
"""

import ast


class SyntaxChecker:
    """L1 语法检查 — 必须通过，否则终止管道"""

    def __init__(self, framework_type="pytest"):
        self.framework_type = framework_type

    def check(self, script_content, testcase_data=None):
        """执行语法检查

        Returns:
            dict: {
                "layer": "L1",
                "name": "语法检查",
                "passed": bool,
                "blocking": True,
                "score": 0 or 100,
                "errors": [str],
            }
        """
        if self.framework_type == "playwright":
            return self._check_typescript(script_content)
        else:
            return self._check_python(script_content)

    def _check_python(self, script_content):
        """Python 语法检查：使用 ast.parse"""
        errors = []
        try:
            ast.parse(script_content)
        except SyntaxError as e:
            errors.append(f"语法错误 (行 {e.lineno}): {e.msg}")

        passed = len(errors) == 0
        return {
            "layer": "L1",
            "name": "语法检查",
            "passed": passed,
            "blocking": True,
            "score": 100 if passed else 0,
            "errors": errors,
        }

    def _check_typescript(self, script_content):
        """TypeScript 基础结构检查"""
        errors = []

        # 检查基本的 import 语句
        if "import" not in script_content and "require" not in script_content:
            errors.append("缺少 import/require 语句")

        # 检查花括号匹配
        open_braces = script_content.count("{")
        close_braces = script_content.count("}")
        if open_braces != close_braces:
            errors.append(f"花括号不匹配: {{ {open_braces} 个, }} {close_braces} 个")

        # 检查圆括号匹配
        open_parens = script_content.count("(")
        close_parens = script_content.count(")")
        if open_parens != close_parens:
            errors.append(f"圆括号不匹配: ( {open_parens} 个, ) {close_parens} 个")

        # 检查 test 函数存在
        if "test(" not in script_content and "test.describe" not in script_content:
            errors.append("缺少 test() 或 test.describe() 定义")

        passed = len(errors) == 0
        return {
            "layer": "L1",
            "name": "语法检查",
            "passed": passed,
            "blocking": True,
            "score": 100 if passed else 0,
            "errors": errors,
        }
