# -*- coding: utf-8 -*-
"""
Pytest 框架适配器
迁移自 project.py 的 build_pytest_project / load_pytest_project 逻辑
"""

import os
import shutil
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
