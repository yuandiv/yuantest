# -*- coding: utf-8 -*-
"""
Playwright 框架适配器
生成 Node.js + Playwright + TypeScript 测试项目
"""

import os
import json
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
