# -*- coding: utf-8 -*-
"""
Robot Framework 适配器
生成 Robot Framework 测试项目
"""

import os
import json
import shutil
import xml.etree.ElementTree as ET
from .base import FrameworkAdapter


def _ensure_directory(path):
    """检查并新建文件夹"""
    if not os.path.exists(path):
        os.makedirs(path)


def _write_file(filename, content):
    """向文件中写入内容"""
    with open(filename, "w", encoding='utf-8') as f:
        f.write(content)


def _read_file(filename):
    """从文件读取内容"""
    with open(filename, "r", encoding='utf-8') as f:
        return f.read()


def _get_full_path_for_module(module):
    """获取模块的全路径"""
    path = []
    current = module
    while current:
        path.append(current.number.lower())
        current = current.parent
    return os.path.join(*reversed(path))


class RobotAdapter(FrameworkAdapter):
    """Robot Framework 适配器"""

    framework_type = "robot"
    runtime = "python"
    file_extension = ".robot"

    def build_project(self, local_path, product, modules, testcases) -> dict:
        """根据数据库数据生成 Robot Framework 测试项目

        Args:
            local_path: 本地存放路径
            product: 产品对象
            modules: 模块列表
            testcases: 用例/JobLog 列表

        Returns:
            dict: {"entry": 入口文件路径, "files": [生成的文件列表]}
        """
        generated_files = []

        for testcase in testcases:
            tc_product = testcase.product
            module = testcase.module

            product_path = os.path.join(local_path, tc_product.number.lower())
            tests_path = os.path.join(product_path, "tests")
            module_path = os.path.join(tests_path, _get_full_path_for_module(module))

            _ensure_directory(product_path)
            _ensure_directory(module_path)

            # 写入产品级配置
            config_path = os.path.join(product_path, "robot.yaml")
            if config_path not in generated_files:
                config_content = tc_product.script or "options: {}\n"
                _write_file(config_path, config_content)
                generated_files.append(config_path)

            # 写入用例脚本
            if testcase.script:
                case_path = os.path.join(module_path, f"{testcase.number.lower()}.robot")
                _write_file(case_path, testcase.script)
                generated_files.append(case_path)

        # 复制框架组件
        self._copy_framework_components(local_path)

        return {"entry": None, "files": generated_files}

    def load_project(self, local_path, product, module, testcase) -> None:
        """从本地 Robot Framework 项目导入脚本到数据库

        Args:
            local_path: 本地项目路径
            product: Product 模型类
            module: Module 模型类
            testcase: TestCase 模型类
        """
        for root, dirs, files in os.walk(local_path):
            for file in files:
                if not file.endswith('.robot'):
                    continue
                if root.endswith('resources') or 'resources' in root.split(os.sep):
                    continue

                if file == 'robot.yaml':
                    if product:
                        content = _read_file(os.path.join(root, file))
                        product_dir = os.path.basename(os.path.dirname(root))
                        product.objects.filter(number__iexact=product_dir).update(script=content)
                else:
                    if testcase:
                        filename, _ = os.path.splitext(file)
                        number = filename.upper()
                        testcase.objects.filter(number=number).update(
                            script=_read_file(os.path.join(root, file))
                        )

    def get_run_command(self, project_path, options=None) -> list:
        """获取 Robot Framework 执行命令"""
        cmd = ["robot", "--outputdir", os.path.join(project_path, "results"), project_path]
        if options:
            if options.get("include"):
                cmd.extend(["--include", options["include"]])
            if options.get("exclude"):
                cmd.extend(["--exclude", options["exclude"]])
            if options.get("variable"):
                for var in options["variable"]:
                    cmd.extend(["--variable", var])
        return cmd

    def parse_report(self, report_path) -> list:
        """解析 Robot Framework output.xml 测试报告"""
        results = []
        try:
            tree = ET.parse(report_path)
            root = tree.getroot()
            for test in root.iter('test'):
                status_elem = test.find('status')
                if status_elem is not None:
                    status = "pass" if status_elem.get('status') == 'PASS' else "fail"
                    message = status_elem.text or ''
                else:
                    status = "unknown"
                    message = ''
                results.append({
                    "case_id": test.get('name', ''),
                    "status": status,
                    "message": message,
                })
        except (ET.ParseError, FileNotFoundError):
            pass

        return results

    def get_project_structure(self) -> dict:
        """返回 Robot Framework 项目结构描述"""
        return {
            "root": "{product_number}/",
            "files": {
                "robot.yaml": "Robot Framework 配置",
            },
            "modules": {
                "tests/{module_path}/": {
                    "{case}.robot": "用例脚本",
                }
            },
            "resources": {
                "keywords/": "自定义关键字",
                "variables/": "变量文件",
            }
        }

    def generate_template(self, testcase) -> str:
        """根据用例步骤生成 Robot Framework 脚本模板"""
        from datetime import datetime
        content = f"""# *****************************************************
# *     SCRIPT GENERATED FROM THE TESTCASE' STEPS     *
# *          generated by yuantest platform           *
# *          {datetime.now().strftime("%Y-%m-%d %H:%M:%S")}                *
# *****************************************************

*** Settings ***
Library    Collections

*** Test Cases ***
"""
        for step in (testcase.steps or []):
            step_id = step.get("id", 0)
            step_desc = step.get("step", "")
            step_exp = step.get("exp", "")
            content += f"""步骤{step_id} {step_desc}
    [Documentation]    预期: {step_exp}
    # TODO: 实现测试逻辑
    Log    执行步骤 {step_id}：{step_desc}

"""
        return content

    def _copy_framework_components(self, local_path):
        """复制框架组件到项目目录"""
        framework_src = os.path.join(
            os.path.dirname(os.path.dirname(__file__)),
            "framework", "robot"
        )
        if os.path.exists(framework_src):
            dest = os.path.join(local_path, "resources")
            if not os.path.exists(dest):
                shutil.copytree(framework_src, dest, ignore=shutil.ignore_patterns('__init__.py'))

    def validate_script(self, script: str, testcase_steps: list = None) -> dict:
        """验证 Robot Framework 脚本质量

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
        """检查 Robot Framework 脚本基本语法正确性

        检查必要的节头、缩进等基本结构。

        Args:
            script: 脚本内容

        Returns:
            tuple: (是否通过, 错误列表)
        """
        errors = []

        # 检查必要的节头
        has_test_cases = '*** Test Cases ***' in script
        if not has_test_cases:
            errors.append("缺少 *** Test Cases *** 节")

        # 检查测试用例名后是否有内容（至少一个关键字或TODO）
        lines = script.split('\n')
        in_test_cases = False
        has_any_test = False
        for line in lines:
            stripped = line.strip()
            if stripped == '*** Test Cases ***':
                in_test_cases = True
                continue
            if in_test_cases and stripped.startswith('***') and stripped != '*** Test Cases ***':
                in_test_cases = False
                continue
            if in_test_cases and stripped and not stripped.startswith('#'):
                # 非注释、非空行 = 有内容
                has_any_test = True
                break

        if in_test_cases and not has_any_test:
            errors.append("*** Test Cases *** 节为空，未定义任何测试用例")

        return len(errors) == 0, errors

    def _static_analyze(self, script: str) -> tuple:
        """静态分析 Robot Framework 脚本质量

        检查项：Settings节导入、测试用例数量、关键字调用等。

        Args:
            script: 脚本内容

        Returns:
            tuple: (评分0-100, 问题列表)
        """
        issues = []
        score = 100

        lines = script.split('\n')

        # 检查 Settings 节
        has_settings = '*** Settings ***' in script
        if not has_settings:
            issues.append("缺少 *** Settings *** 节，建议添加 Library 导入")
            score -= 10

        # 检查 Library 导入
        has_library = any(line.strip().startswith('Library') for line in lines)
        if has_settings and not has_library:
            issues.append("Settings 中缺少 Library 导入")
            score -= 15

        # 统计测试用例数
        test_count = 0
        in_test_cases = False
        for line in lines:
            stripped = line.strip()
            if stripped == '*** Test Cases ***':
                in_test_cases = True
                continue
            if in_test_cases and stripped.startswith('***'):
                in_test_cases = False
                continue
            # 非缩进行 = 测试用例名
            if in_test_cases and stripped and not stripped.startswith('#') and not stripped.startswith('['):
                test_count += 1

        if test_count == 0:
            issues.append("未发现测试用例定义")
            score -= 30

        # 检查 TODO 占位符
        todo_count = sum(1 for line in lines if '# TODO' in line or '#TODO' in line)
        if todo_count > 0:
            issues.append(f"脚本中包含 {todo_count} 个 TODO 占位符，需补充实现")
            score -= min(todo_count * 5, 20)

        return max(score, 0), issues

    def _check_semantic_coverage(self, script: str, testcase_steps: list = None) -> float:
        """检查脚本对用例步骤的语义覆盖率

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

            keywords = [w for w in step_text.split() if len(w) > 2]
            if keywords and any(kw in script_lower for kw in keywords):
                covered += 1
                continue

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
            if "Settings" in issue:
                suggestions.append("请添加 *** Settings *** 节并导入必要的 Library")
            elif "Library" in issue:
                suggestions.append("请在 Settings 节中添加 Library 导入，如 Library    SeleniumLibrary")
            elif "TODO" in issue:
                suggestions.append("请补充 TODO 占位处的实际关键字调用")

        if result["semantic_coverage"] < 0.5:
            suggestions.append("脚本对用例步骤的覆盖率较低，请确保覆盖所有测试步骤")

        if result["overall_score"] >= 60 and result["overall_score"] < 75:
            suggestions.append("脚本质量一般，建议补充更多关键字和断言")
        elif result["overall_score"] < 60:
            suggestions.append("脚本质量较差，请参考模板重新生成")

        return suggestions
