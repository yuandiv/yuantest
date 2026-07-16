# -*- coding: utf-8 -*-
"""
Playwright 框架适配器
生成 Node.js + Playwright + TypeScript 测试项目
"""

import os
import json
import re
import shutil
from .base import FrameworkAdapter


def _ensure_directory(path):
    if not os.path.exists(path):
        os.makedirs(path)


def _write_file(filename, content):
    with open(filename, "w", encoding='utf-8') as f:
        f.write(content)


def _read_file(filename):
    with open(filename, "r", encoding='utf-8') as f:
        return f.read()


def _get_full_path_for_module(module):
    path = []
    current = module
    while current:
        path.append(current.number.lower())
        current = current.parent
    return os.path.join(*reversed(path))


# Playwright 配置模板
PLAYWRIGHT_CONFIG_TS = """import { defineConfig } from '@playwright/test';

export default defineConfig({
  testDir: './tests',
  timeout: 30000,
  retries: 0,
  reporter: [['json', { outputFile: 'report.json' }]],
  use: {
    baseURL: process.env.API_BASE_URL || 'http://localhost:8000',
    screenshot: 'only-on-failure',
    trace: 'retain-on-failure',
  },
});
"""

# package.json 模板
PACKAGE_JSON = """{
  "name": "yuantest-playwright",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "test": "playwright test",
    "test:headed": "playwright test --headed"
  },
  "devDependencies": {
    "@playwright/test": "^1.40.0"
  }
}
"""

# tsconfig.json 模板
TSCONFIG_JSON = """{
  "compilerOptions": {
    "target": "ES2020",
    "module": "commonjs",
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "forceConsistentCasingInFileNames": true
  },
  "include": ["tests/**/*", "support/**/*"]
}
"""


class PlaywrightAdapter(FrameworkAdapter):
    """Playwright 框架适配器"""

    framework_type = "playwright"
    runtime = "node"
    file_extension = ".spec.ts"

    def build_project(self, local_path, product, modules, testcases) -> dict:
        """生成 Playwright 测试项目"""
        generated_files = []

        for testcase in testcases:
            tc_product = testcase.product
            module = testcase.module

            # 创建目录结构
            product_path = os.path.join(local_path, tc_product.number.lower())
            tests_path = os.path.join(product_path, "tests")
            module_path = os.path.join(tests_path, _get_full_path_for_module(module))

            _ensure_directory(product_path)
            _ensure_directory(module_path)

            # 写入配置文件
            config_path = os.path.join(product_path, "playwright.config.ts")
            if config_path not in generated_files:
                config_content = tc_product.script or PLAYWRIGHT_CONFIG_TS
                _write_file(config_path, config_content)
                generated_files.append(config_path)

            pkg_path = os.path.join(product_path, "package.json")
            if pkg_path not in generated_files:
                _write_file(pkg_path, PACKAGE_JSON)
                generated_files.append(pkg_path)

            ts_path = os.path.join(product_path, "tsconfig.json")
            if ts_path not in generated_files:
                _write_file(ts_path, TSCONFIG_JSON)
                generated_files.append(ts_path)

            # 写入用例脚本
            if testcase.script:
                case_path = os.path.join(module_path, f"{testcase.number.lower()}.spec.ts")
                _write_file(case_path, testcase.script)
                generated_files.append(case_path)

        # 复制框架组件
        self._copy_framework_components(local_path)

        return {"entry": None, "files": generated_files}

    def load_project(self, local_path, product, module, testcase) -> None:
        """从本地 Playwright 项目导入脚本到数据库"""
        for root, dirs, files in os.walk(local_path):
            for file in files:
                if not file.endswith(('.ts', '.js')):
                    continue
                if root.endswith('support') or 'support' in root.split(os.sep):
                    continue
                if file in ('playwright.config.ts', 'package.json', 'tsconfig.json'):
                    # 产品级配置
                    if file == 'playwright.config.ts' and product:
                        content = _read_file(os.path.join(root, file))
                        # 查找产品并更新 script 字段
                        product_dir = os.path.basename(os.path.dirname(root))
                        product.objects.filter(number__iexact=product_dir).update(script=content)
                elif file.endswith('.spec.ts') or file.endswith('.spec.js'):
                    # 用例脚本
                    if testcase:
                        filename, _ = os.path.splitext(file)
                        number = filename.replace('.spec', '').upper()
                        testcase.objects.filter(number=number).update(
                            script=_read_file(os.path.join(root, file))
                        )

    def get_run_command(self, project_path, options=None) -> list:
        """获取 Playwright 执行命令"""
        cmd = ["npx", "playwright", "test", project_path, "--reporter=json"]
        if options:
            if options.get("project"):
                cmd.extend(["--project", options["project"]])
            if options.get("grep"):
                cmd.extend(["--grep", options["grep"]])
        return cmd

    def parse_report(self, report_path) -> list:
        """解析 Playwright JSON 测试报告"""
        results = []
        try:
            with open(report_path, 'r', encoding='utf-8') as f:
                report = json.load(f)

            for suite in report.get('suites', []):
                self._parse_suite(suite, results)
        except (json.JSONDecodeError, FileNotFoundError):
            pass

        return results

    def _parse_suite(self, suite, results):
        """递归解析 suite"""
        for spec in suite.get('specs', []):
            for test in spec.get('tests', []):
                for result in test.get('results', []):
                    results.append({
                        "case_id": spec.get('file', ''),
                        "status": result.get('status', 'unknown'),
                        "message": result.get('error', {}).get('message', '') if result.get('error') else '',
                    })
        for child in suite.get('suites', []):
            self._parse_suite(child, results)

    def get_project_structure(self) -> dict:
        """返回 Playwright 项目结构描述"""
        return {
            "root": "{product_number}/",
            "files": {
                "playwright.config.ts": "Playwright 配置",
                "package.json": "Node.js 依赖",
                "tsconfig.json": "TypeScript 配置",
            },
            "modules": {
                "tests/{module_path}/": {
                    "{case}.spec.ts": "用例脚本",
                }
            },
            "support": {
                "fixtures/": "业务 fixture",
                "pages/": "页面对象模型",
                "utils/": "工具函数",
            }
        }

    def generate_template(self, testcase) -> str:
        """根据用例步骤生成 Playwright TypeScript 脚本模板"""
        from datetime import datetime
        content = f"""import {{ test, expect }} from "@playwright/test";

// *****************************************************
// *     SCRIPT GENERATED FROM THE TESTCASE' STEPS     *
// *          generated by yuantest platform           *
// *          {datetime.now().strftime("%Y-%m-%d %H:%M:%S")}                *
// *****************************************************

const BASE_URL = process.env.API_BASE_URL || "http://localhost:8000";
"""
        for step in (testcase.steps or []):
            step_id = step.get("id", 0)
            step_desc = step.get("step", "")
            step_exp = step.get("exp", "")
            content += f"""
test("step_{step_id:03d}", async ({{ page }}) => {{
  // 步骤{step_id}: {step_desc}
  // 预期: {step_exp}
  // TODO: 实现测试逻辑
  console.log("执行步骤 {step_id}：{step_desc}");
  expect(true).toBeTruthy();
}});
"""
        return content

    def _copy_framework_components(self, local_path):
        """复制框架组件到项目目录"""
        framework_src = os.path.join(
            os.path.dirname(os.path.dirname(__file__)),
            "framework", "playwright"
        )
        if os.path.exists(framework_src):
            dest = os.path.join(local_path, "support")
            if not os.path.exists(dest):
                shutil.copytree(framework_src, dest, ignore=shutil.ignore_patterns('__init__.py'))

    def validate_script(self, script: str, testcase_steps: list = None) -> dict:
        """验证 Playwright TypeScript 脚本质量

        执行三层检查：语法检查(正则+结构验证)、静态分析(导入/测试/断言)、语义覆盖率(步骤覆盖)。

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
        """检查 TypeScript 脚本基本语法正确性

        使用正则匹配检查常见的语法错误，如未闭合的括号、引号等。

        Args:
            script: 脚本内容

        Returns:
            tuple: (是否通过, 错误列表)
        """
        errors = []

        # 检查花括号匹配
        open_braces = script.count('{')
        close_braces = script.count('}')
        if open_braces != close_braces:
            errors.append(f"花括号不匹配: {open_braces}个 '{{' vs {close_braces}个 '}}'")

        # 检查圆括号匹配
        open_parens = script.count('(')
        close_parens = script.count(')')
        if open_parens != close_parens:
            errors.append(f"圆括号不匹配: {open_parens}个 '(' vs {close_parens}个 ')'")

        # 检查方括号匹配
        open_brackets = script.count('[')
        close_brackets = script.count(']')
        if open_brackets != close_brackets:
            errors.append(f"方括号不匹配: {open_brackets}个 '[' vs {close_brackets}个 ']'")

        # 检查 test() 调用是否有对应的闭合
        test_pattern = re.compile(r'test\s*\(\s*["\']', re.DOTALL)
        test_matches = test_pattern.findall(script)

        return len(errors) == 0, errors

    def _static_analyze(self, script: str) -> tuple:
        """静态分析 Playwright 脚本质量

        检查项：Playwright 导入、test 调用、expect 断言等。

        Args:
            script: 脚本内容

        Returns:
            tuple: (评分0-100, 问题列表)
        """
        issues = []
        score = 100

        # 检查 Playwright 导入
        has_playwright_import = bool(re.search(r'import\s+.*\s+from\s+["\']@playwright/test["\']', script))
        if not has_playwright_import:
            issues.append("缺少 @playwright/test 导入")
            score -= 15

        # 检查 test 调用
        test_calls = re.findall(r'test\s*\(\s*["\']([^"\']+)', script)
        if not test_calls:
            issues.append("缺少 test() 测试用例定义")
            score -= 30

        # 检查 expect 断言
        expect_calls = re.findall(r'expect\s*\(', script)
        if not expect_calls and test_calls:
            issues.append("测试中缺少 expect 断言")
            score -= 25
        elif test_calls and len(expect_calls) < len(test_calls):
            issues.append(f"断言数量不足（{len(expect_calls)}个expect / {len(test_calls)}个test），建议每个测试至少包含一个断言")
            score -= 10

        # 检查是否有 TODO 占位符
        todo_count = len(re.findall(r'//\s*TODO', script, re.IGNORECASE))
        if todo_count > 0:
            issues.append(f"脚本中包含 {todo_count} 个 TODO 占位符，需补充实现")
            score -= min(todo_count * 5, 20)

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
            if "@playwright/test" in issue:
                suggestions.append("请在脚本头部添加 `import { test, expect } from '@playwright/test'`")
            elif "test()" in issue:
                suggestions.append("请使用 test() 定义测试用例，如 test('登录成功', async ({ page }) => { ... })")
            elif "expect" in issue:
                suggestions.append("请在测试中添加 expect 断言来验证预期结果")
            elif "TODO" in issue:
                suggestions.append("请补充 TODO 占位处的实际测试逻辑")

        if result["semantic_coverage"] < 0.5:
            suggestions.append("脚本对用例步骤的覆盖率较低，请确保覆盖所有测试步骤")
        elif result["semantic_coverage"] < 0.8:
            suggestions.append("脚本对部分用例步骤未覆盖，建议补充对应的测试逻辑")

        if not suggestions:
            suggestions.append("脚本质量良好，无需额外修改")

        return suggestions
