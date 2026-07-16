# -*- coding: utf-8 -*-
"""
Pytest 框架适配器
迁移自 project.py 的 build_pytest_project / load_pytest_project 逻辑
"""

import os
import ast
import py_compile
import shutil
import tempfile
from .base import FrameworkAdapter


def _ensure_directory(path):
    """检查并新建文件夹"""
    if not os.path.exists(path):
        os.makedirs(path)


def _get_full_path_for_module(module):
    """获取模块的全路径"""
    path = []
    current_module = module
    while current_module:
        path.append(current_module.number.lower())
        current_module = current_module.parent
    return os.path.join(*reversed(path))


def _write_content_to_file(filename, content):
    """向文件中写入内容"""
    with open(filename, "w", encoding='utf-8') as file:
        file.write(content)


def _read_content_from_file(filename):
    """从文件读取内容"""
    with open(filename, "r", encoding='utf-8') as file:
        return file.read()


# 默认 main.py 内容（修复：使用 pytest.main 替代不存在的 yuantest.main）
DEFAULT_MAIN_SCRIPT = """import pytest

def main():
    # 执行当前目录文件夹下的所有测试用例
    # 使用 -v 参数使输出更加详细，使用 -s 参数允许打印输出
    pytest.main(['-vs', '.'])

if __name__ == '__main__':
    main()
"""


class PytestAdapter(FrameworkAdapter):
    """Pytest 框架适配器"""

    framework_type = "pytest"
    runtime = "python"
    file_extension = ".py"

    def build_project(self, local_path, product, modules, testcases) -> dict:
        """根据数据库数据生成 pytest 测试项目

        Args:
            local_path: 本地存放路径
            product: 产品对象
            modules: 模块列表（未使用，从 testcases 推导）
            testcases: 用例/JobLog 列表

        Returns:
            dict: {"entry": 入口文件路径, "files": [生成的文件列表]}
        """
        generated_files = []

        for testcase in testcases:
            tc_product = testcase.product
            module = testcase.module

            # 创建产品、模块和测试用例的路径
            product_path = os.path.join(local_path, tc_product.number.lower())
            module_path = os.path.join(product_path, _get_full_path_for_module(module))

            # 确保目录存在
            _ensure_directory(product_path)
            _ensure_directory(module_path)

            # 写入 main.py（产品级入口）
            main_py_path = os.path.join(product_path, "main.py")
            main_content = tc_product.script or DEFAULT_MAIN_SCRIPT
            _write_content_to_file(main_py_path, main_content)
            if main_py_path not in generated_files:
                generated_files.append(main_py_path)

            # 写入 conftest.py（模块级 fixture）
            conftest_path = os.path.join(module_path, "conftest.py")
            conftest_content = module.script or "# Empty module script\n"
            _write_content_to_file(conftest_path, conftest_content)
            if conftest_path not in generated_files:
                generated_files.append(conftest_path)

            # 写入用例脚本
            if testcase.script:
                case_path = os.path.join(module_path, f"{testcase.number.lower()}.py")
                _write_content_to_file(case_path, testcase.script)
                generated_files.append(case_path)

        # 复制框架组件到项目目录
        self._copy_framework_components(local_path)

        entry = os.path.join(local_path, product.number.lower(), "main.py") if product else None
        return {"entry": entry, "files": generated_files}

    def load_project(self, local_path, product, module, testcase) -> None:
        """从本地 pytest 项目导入脚本到数据库

        Args:
            local_path: 本地项目路径
            product: Product 模型类
            module: Module 模型类
            testcase: TestCase 模型类
        """
        for root, dirs, files in os.walk(local_path):
            for file in files:
                # 跳过非 Python 文件和框架组件
                if not file.endswith('.py'):
                    continue
                if root.endswith('framework') or 'framework' in root.split(os.sep):
                    continue

                filename, _ = os.path.splitext(file)
                number = os.path.basename(root).upper()

                if filename == 'main':
                    model = product
                elif filename == 'conftest':
                    model = module
                else:
                    model = testcase
                    number, _ = os.path.splitext(os.path.basename(os.path.join(root, file)))
                    number = number.upper()

                model.objects.filter(number=number).update(
                    script=_read_content_from_file(os.path.join(root, file))
                )

    def get_run_command(self, project_path, options=None) -> list:
        """获取 pytest 执行命令"""
        cmd = ["python", "-m", "pytest", "-vs", project_path]
        if options:
            if options.get("junitxml"):
                cmd.append(f"--junitxml={options['junitxml']}")
            if options.get("markers"):
                cmd.append(f"-m {options['markers']}")
        return cmd

    def parse_report(self, report_path) -> list:
        """解析 JUnit XML 测试报告"""
        import xml.etree.ElementTree as ET

        results = []
        try:
            tree = ET.parse(report_path)
            root = tree.getroot()
            for testcase in root.iter('testcase'):
                classname = testcase.get('classname', '')
                name = testcase.get('name', '')
                failure = testcase.find('failure')
                error = testcase.find('error')
                skipped = testcase.find('skipped')

                if failure is not None:
                    status = "fail"
                    message = failure.get('message', failure.text or '')
                elif error is not None:
                    status = "error"
                    message = error.get('message', error.text or '')
                elif skipped is not None:
                    status = "skip"
                    message = skipped.get('message', '')
                else:
                    status = "pass"
                    message = ''

                results.append({
                    "case_id": f"{classname}.{name}",
                    "status": status,
                    "message": message,
                })
        except (ET.ParseError, FileNotFoundError):
            pass

        return results

    def get_project_structure(self) -> dict:
        """返回 pytest 项目结构描述"""
        return {
            "root": "{product_number}/",
            "files": {
                "main.py": "产品级入口",
                "conftest.py": "产品级 fixture",
                "pytest.ini": "pytest 配置",
            },
            "modules": {
                "{module_path}/": {
                    "conftest.py": "模块级 fixture",
                    "test_{case_number}.py": "用例脚本",
                }
            }
        }

    def generate_template(self, testcase) -> str:
        """根据用例步骤生成 pytest 脚本模板"""
        from datetime import datetime
        content = f"""#!/usr/bin/env python
# -*- coding: utf-8 -*-
import pytest
import os
from framework.common.config import Config

BASE_URL = os.getenv("API_BASE_URL", "http://localhost:8000")

# *****************************************************
# *     SCRIPT GENERATED FROM THE TESTCASE' STEPS     *
# *          generated by yuantest platform           *
# *          {datetime.now().strftime("%Y-%m-%d %H:%M:%S")}                *
# *****************************************************
"""
        for step in (testcase.steps or []):
            step_id = step.get("id", 0)
            step_desc = step.get("step", "")
            step_exp = step.get("exp", "")
            content += f"""
def test_step_{step_id:03d}():
    \"\"\"步骤{step_id}: {step_desc}
    预期: {step_exp}
    \"\"\"
    # TODO: 实现测试逻辑
    print("执行步骤 {step_id}：{step_desc}")
    assert True
"""
        return content

    def _copy_framework_components(self, local_path):
        """复制框架组件到项目目录"""
        framework_src = os.path.join(
            os.path.dirname(os.path.dirname(__file__)),
            "framework", "pytest"
        )
        if os.path.exists(framework_src):
            dest = os.path.join(local_path, "framework")
            if not os.path.exists(dest):
                shutil.copytree(framework_src, dest)

    def validate_script(self, script: str, testcase_steps: list = None) -> dict:
        """验证 pytest 脚本质量

        执行三层检查：语法检查(py_compile+ast)、静态分析(导入/函数/断言)、语义覆盖率(步骤覆盖)。

        Args:
            script: 脚本内容
            testcase_steps: 用例步骤列表（可选，用于语义覆盖率检查）

        Returns:
            dict: 质量检查结果
        """
        result = {
            "syntax_passed": False,
            "syntax_errors": [],
            "static_score": 0,
            "static_issues": [],
            "semantic_coverage": 0.0,
            "overall_score": 0,
            "quality_level": "poor",
            "suggestions": [],
        }

        if not script or not script.strip():
            result["syntax_errors"].append("脚本内容为空")
            result["suggestions"].append("请先生成脚本内容")
            return result

        # 第一层：语法检查
        syntax_passed, syntax_errors = self._check_syntax(script)
        result["syntax_passed"] = syntax_passed
        result["syntax_errors"] = syntax_errors

        if not syntax_passed:
            result["suggestions"].append("脚本存在语法错误，请修复后再进行后续检查")
            result["overall_score"] = 0
            result["quality_level"] = "poor"
            return result

        # 第二层：静态分析
        static_score, static_issues = self._static_analyze(script)
        result["static_score"] = static_score
        result["static_issues"] = static_issues

        # 第三层：语义覆盖率
        semantic_coverage = self._check_semantic_coverage(script, testcase_steps)
        result["semantic_coverage"] = round(semantic_coverage, 2)

        # 计算综合评分
        overall = int(syntax_passed * 30 + static_score * 0.5 + semantic_coverage * 20)
        result["overall_score"] = min(overall, 100)

        # 确定质量等级
        if result["overall_score"] >= 90:
            result["quality_level"] = "excellent"
        elif result["overall_score"] >= 75:
            result["quality_level"] = "good"
        elif result["overall_score"] >= 60:
            result["quality_level"] = "fair"
        else:
            result["quality_level"] = "poor"

        # 生成改进建议
        result["suggestions"] = self._generate_suggestions(result, static_issues)

        return result

    def _check_syntax(self, script: str) -> tuple:
        """检查 Python 脚本语法正确性

        使用 py_compile 检查编译级语法错误，使用 ast 检查结构级语法问题。

        Args:
            script: 脚本内容

        Returns:
            tuple: (是否通过, 错误列表)
        """
        errors = []

        # py_compile 检查
        try:
            with tempfile.NamedTemporaryFile(suffix='.py', mode='w', delete=False, encoding='utf-8') as f:
                f.write(script)
                temp_path = f.name
            try:
                py_compile.compile(temp_path, doraise=True)
            finally:
                os.unlink(temp_path)
        except py_compile.PyCompileError as e:
            errors.append(f"编译错误: {str(e)}")

        # AST 解析检查
        try:
            ast.parse(script)
        except SyntaxError as e:
            errors.append(f"语法错误 (行{e.lineno}): {e.msg}")

        return len(errors) == 0, errors

    def _static_analyze(self, script: str) -> tuple:
        """静态分析 pytest 脚本质量

        检查项：是否有 pytest 导入、是否有测试函数、是否有断言、断言数量等。

        Args:
            script: 脚本内容

        Returns:
            tuple: (评分0-100, 问题列表)
        """
        issues = []
        score = 100

        try:
            tree = ast.parse(script)
        except SyntaxError:
            return 0, ["脚本无法解析"]

        # 检查 pytest 导入
        has_pytest_import = False
        for node in ast.walk(tree):
            if isinstance(node, ast.Import):
                for alias in node.names:
                    if alias.name == 'pytest':
                        has_pytest_import = True
            elif isinstance(node, ast.ImportFrom):
                if node.module == 'pytest':
                    has_pytest_import = True
        if not has_pytest_import:
            issues.append("缺少 pytest 导入")
            score -= 15

        # 检查测试函数
        test_functions = [
            node for node in ast.walk(tree)
            if isinstance(node, ast.FunctionDef) and node.name.startswith('test_')
        ]
        if not test_functions:
            issues.append("缺少 test_ 开头的测试函数")
            score -= 30

        # 检查断言
        assert_count = 0
        for node in ast.walk(tree):
            if isinstance(node, ast.Assert):
                assert_count += 1
            elif isinstance(node, ast.Call):
                func = node.func
                if isinstance(func, ast.Attribute) and func.attr in ('assertEqual', 'assertIn', 'assertTrue', 'assertFalse', 'assertIsNone', 'assertRaises'):
                    assert_count += 1

        if assert_count == 0 and test_functions:
            issues.append("测试函数中缺少 assert 断言")
            score -= 25
        elif test_functions and assert_count < len(test_functions):
            issues.append(f"断言数量不足（{assert_count}个断言 / {len(test_functions)}个测试函数），建议每个测试函数至少包含一个断言")
            score -= 10

        # 检查是否有 pass 占位符
        for func in test_functions:
            body = func.body
            if len(body) == 1 and isinstance(body[0], ast.Pass):
                issues.append(f"测试函数 {func.name} 仅有 pass 占位符，需补充实现")
                score -= 10

        return max(score, 0), issues

    def _check_semantic_coverage(self, script: str, testcase_steps: list = None) -> float:
        """检查脚本对用例步骤的语义覆盖率

        通过关键词匹配判断脚本是否覆盖了用例步骤中描述的操作。

        Args:
            script: 脚本内容
            testcase_steps: 用例步骤列表

        Returns:
            float: 覆盖率(0-1)
        """
        if not testcase_steps:
            return 1.0

        script_lower = script.lower()
        covered = 0

        for step in testcase_steps:
            step_text = step.get("step", "").lower()
            expected = step.get("exp", "").lower()

            # 检查步骤描述中的关键词是否出现在脚本中
            keywords = [w for w in step_text.split() if len(w) > 2]
            if keywords and any(kw in script_lower for kw in keywords):
                covered += 1
                continue

            # 检查预期结果关键词
            expected_keywords = [w for w in expected.split() if len(w) > 2]
            if expected_keywords and any(kw in script_lower for kw in expected_keywords):
                covered += 1

        return covered / len(testcase_steps) if testcase_steps else 1.0

    def _generate_suggestions(self, result: dict, static_issues: list) -> list:
        """根据检查结果生成改进建议

        Args:
            result: 检查结果字典
            static_issues: 静态分析问题列表

        Returns:
            list: 改进建议列表
        """
        suggestions = []

        if not result["syntax_passed"]:
            suggestions.append("脚本存在语法错误，请先修复语法问题")

        for issue in static_issues:
            if "缺少 pytest 导入" in issue:
                suggestions.append("请在脚本头部添加 `import pytest`")
            elif "缺少 test_" in issue:
                suggestions.append("请使用 test_ 前缀命名测试函数，如 test_login_success")
            elif "缺少 assert" in issue:
                suggestions.append("请在测试函数中添加 assert 断言来验证预期结果")
            elif "断言数量不足" in issue:
                suggestions.append("建议每个测试函数至少包含一个 assert 断言")
            elif "pass 占位符" in issue:
                suggestions.append("请补充 pass 占位函数的实际测试逻辑")

        if result["semantic_coverage"] < 0.5:
            suggestions.append("脚本对用例步骤的覆盖率较低，请确保覆盖所有测试步骤")
        elif result["semantic_coverage"] < 0.8:
            suggestions.append("脚本对部分用例步骤未覆盖，建议补充对应的测试逻辑")

        if not suggestions:
            suggestions.append("脚本质量良好，无需额外修改")

        return suggestions
