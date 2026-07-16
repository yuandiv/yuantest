# -*- coding: utf-8 -*-
"""
Cypress 框架适配器
生成 Cypress + JavaScript 测试项目
"""

import os
import json
import re
import shutil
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


# cypress.config.js 模板
CYPRESS_CONFIG_JS = """const { defineConfig } = require('cypress');

module.exports = defineConfig({
  e2e: {
    baseUrl: process.env.API_BASE_URL || 'http://localhost:8000',
    specPattern: 'cypress/e2e/**/*.cy.{js,jsx,ts,tsx}',
    viewportWidth: 1280,
    viewportHeight: 720,
    video: false,
    screenshotOnRunFailure: true,
  },
});
"""

# package.json 模板
PACKAGE_JSON = """{
  "name": "yuantest-cypress",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "test": "cypress run",
    "test:open": "cypress open"
  },
  "devDependencies": {
    "cypress": "^13.0.0"
  }
}
"""


class CypressAdapter(FrameworkAdapter):
    """Cypress 框架适配器"""

    framework_type = "cypress"
    runtime = "node"
    file_extension = ".cy.js"

    def build_project(self, local_path, product, modules, testcases) -> dict:
        """根据数据库数据生成 Cypress 测试项目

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
            e2e_path = os.path.join(product_path, "cypress", "e2e")
            module_path = os.path.join(e2e_path, _get_full_path_for_module(module))

            _ensure_directory(product_path)
            _ensure_directory(module_path)

            # 写入配置文件
            config_path = os.path.join(product_path, "cypress.config.js")
            if config_path not in generated_files:
                config_content = tc_product.script or CYPRESS_CONFIG_JS
                _write_file(config_path, config_content)
                generated_files.append(config_path)

            pkg_path = os.path.join(product_path, "package.json")
            if pkg_path not in generated_files:
                _write_file(pkg_path, PACKAGE_JSON)
                generated_files.append(pkg_path)

            # 写入用例脚本
            if testcase.script:
                case_path = os.path.join(module_path, f"{testcase.number.lower()}.cy.js")
                _write_file(case_path, testcase.script)
                generated_files.append(case_path)

        # 复制框架组件
        self._copy_framework_components(local_path)

        return {"entry": None, "files": generated_files}

    def load_project(self, local_path, product, module, testcase) -> None:
        """从本地 Cypress 项目导入脚本到数据库

        Args:
            local_path: 本地项目路径
            product: Product 模型类
            module: Module 模型类
            testcase: TestCase 模型类
        """
        for root, dirs, files in os.walk(local_path):
            for file in files:
                if not file.endswith(('.js', '.ts')):
                    continue
                if root.endswith('support') or 'support' in root.split(os.sep):
                    continue
                if root.endswith('plugins') or 'plugins' in root.split(os.sep):
                    continue

                if file == 'cypress.config.js' or file == 'cypress.config.ts':
                    if product:
                        content = _read_file(os.path.join(root, file))
                        product_dir = os.path.basename(os.path.dirname(root))
                        product.objects.filter(number__iexact=product_dir).update(script=content)
                elif file.endswith('.cy.js') or file.endswith('.cy.ts'):
                    if testcase:
                        filename = file.replace('.cy', '').replace('.js', '').replace('.ts', '')
                        number = filename.upper()
                        testcase.objects.filter(number=number).update(
                            script=_read_file(os.path.join(root, file))
                        )

    def get_run_command(self, project_path, options=None) -> list:
        """获取 Cypress 执行命令"""
        cmd = ["npx", "cypress", "run", "--project", project_path, "--reporter", "json"]
        if options:
            if options.get("spec"):
                cmd.extend(["--spec", options["spec"]])
            if options.get("browser"):
                cmd.extend(["--browser", options["browser"]])
        return cmd

    def parse_report(self, report_path) -> list:
        """解析 Cypress JSON 测试报告"""
        results = []
        try:
            with open(report_path, 'r', encoding='utf-8') as f:
                report = json.load(f)

            for run in report.get('runs', []):
                for spec in run.get('tests', []):
                    for test in spec.get('tests', []):
                        for result in test.get('results', []):
                            results.append({
                                "case_id": test.get('title', ''),
                                "status": result.get('state', 'unknown'),
                                "message": result.get('error', '') if result.get('error') else '',
                            })
        except (json.JSONDecodeError, FileNotFoundError):
            pass

        return results

    def get_project_structure(self) -> dict:
        """返回 Cypress 项目结构描述"""
        return {
            "root": "{product_number}/",
            "files": {
                "cypress.config.js": "Cypress 配置",
                "package.json": "Node.js 依赖",
            },
            "modules": {
                "cypress/e2e/{module_path}/": {
                    "{case}.cy.js": "用例脚本",
                }
            },
            "support": {
                "cypress/support/": "自定义命令和工具",
                "cypress/fixtures/": "测试数据",
            }
        }

    def generate_template(self, testcase) -> str:
        """根据用例步骤生成 Cypress JavaScript 脚本模板"""
        from datetime import datetime
        content = f"""// *****************************************************
// *     SCRIPT GENERATED FROM THE TESTCASE' STEPS     *
// *          generated by yuantest platform           *
// *          {datetime.now().strftime("%Y-%m-%d %H:%M:%S")}                *
// *****************************************************

const BASE_URL = Cypress.env("API_BASE_URL") || "http://localhost:8000";
"""
        for step in (testcase.steps or []):
            step_id = step.get("id", 0)
            step_desc = step.get("step", "")
            step_exp = step.get("exp", "")
            content += f"""
describe("步骤{step_id}", () => {{
  it("{step_desc}", () => {{
    // 预期: {step_exp}
    // TODO: 实现测试逻辑
    cy.log("执行步骤 {step_id}：{step_desc}");
    expect(true).to.be.true;
  }});
}});
"""
        return content

    def _copy_framework_components(self, local_path):
        """复制框架组件到项目目录"""
        framework_src = os.path.join(
            os.path.dirname(os.path.dirname(__file__)),
            "framework", "cypress"
        )
        if os.path.exists(framework_src):
            dest = os.path.join(local_path, "cypress", "support")
            if not os.path.exists(dest):
                shutil.copytree(framework_src, dest, ignore=shutil.ignore_patterns('__init__.py'))

    def validate_script(self, script: str, testcase_steps: list = None) -> dict:
        """验证 Cypress JavaScript 脚本质量

        执行三层检查：语法检查(括号匹配)、静态分析(describe/it/expect)、语义覆盖率(步骤覆盖)。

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
        """检查 JavaScript 脚本基本语法正确性

        使用括号匹配检查常见的语法错误。

        Args:
            script: 脚本内容

        Returns:
            tuple: (是否通过, 错误列表)
        """
        errors = []

        for char_pair in [('{', '}'), ('(', ')'), ('[', ']')]:
            if script.count(char_pair[0]) != script.count(char_pair[1]):
                errors.append(f"{char_pair[0]}{char_pair[1]} 不匹配: {script.count(char_pair[0])}个 '{char_pair[0]}' vs {script.count(char_pair[1])}个 '{char_pair[1]}'")

        return len(errors) == 0, errors

    def _static_analyze(self, script: str) -> tuple:
        """静态分析 Cypress 脚本质量

        检查项：describe/it 调用、expect 断言等。

        Args:
            script: 脚本内容

        Returns:
            tuple: (评分0-100, 问题列表)
        """
        issues = []
        score = 100

        # 检查 describe 调用
        describe_calls = re.findall(r'describe\s*\(\s*["\']([^"\']+)', script)
        if not describe_calls:
            issues.append("缺少 describe() 测试套件定义")
            score -= 20

        # 检查 it 调用
        it_calls = re.findall(r'\bit\s*\(\s*["\']([^"\']+)', script)
        if not it_calls:
            issues.append("缺少 it() 测试用例定义")
            score -= 30

        # 检查 expect 或 should 断言
        expect_calls = re.findall(r'expect\s*\(', script)
        should_calls = re.findall(r'\.should\s*\(', script)
        total_assertions = len(expect_calls) + len(should_calls)
        if total_assertions == 0 and it_calls:
            issues.append("测试中缺少断言（expect 或 should）")
            score -= 25
        elif it_calls and total_assertions < len(it_calls):
            issues.append(f"断言数量不足（{total_assertions}个断言 / {len(it_calls)}个测试），建议每个测试至少包含一个断言")
            score -= 10

        # 检查 cy 命令
        cy_commands = re.findall(r'cy\.\w+', script)
        if not cy_commands and it_calls:
            issues.append("测试中未使用任何 cy 命令，建议使用 Cypress API 进行操作")
            score -= 10

        # 检查 TODO 占位符
        todo_count = len(re.findall(r'//\s*TODO', script, re.IGNORECASE))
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
            if "describe" in issue:
                suggestions.append("请使用 describe() 定义测试套件")
            elif "it()" in issue:
                suggestions.append("请使用 it() 定义测试用例，如 it('登录成功', () => { ... })")
            elif "断言" in issue:
                suggestions.append("请在测试中添加 expect 或 should 断言来验证预期结果")
            elif "cy 命令" in issue:
                suggestions.append("建议使用 Cypress API（如 cy.visit, cy.get, cy.type 等）进行页面操作")
            elif "TODO" in issue:
                suggestions.append("请补充 TODO 占位处的实际测试逻辑")

        if result["semantic_coverage"] < 0.5:
            suggestions.append("脚本对用例步骤的覆盖率较低，请确保覆盖所有测试步骤")

        if result["overall_score"] >= 60 and result["overall_score"] < 75:
            suggestions.append("脚本质量一般，建议补充更多 cy 命令和断言")
        elif result["overall_score"] < 60:
            suggestions.append("脚本质量较差，请参考模板重新生成")

        return suggestions
