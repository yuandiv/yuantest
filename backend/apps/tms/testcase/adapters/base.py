# -*- coding: utf-8 -*-
"""
测试框架适配器基类
定义统一的框架适配接口，支持多种测试框架（pytest、playwright 等）
"""

from abc import ABC, abstractmethod


class FrameworkAdapter(ABC):
    """测试框架适配器基类

    每种测试框架实现一个适配器，统一项目构建、脚本导入、执行命令、报告解析等接口。
    """

    @property
    @abstractmethod
    def framework_type(self) -> str:
        """框架类型标识，如 'pytest', 'playwright'"""
        ...

    @property
    @abstractmethod
    def runtime(self) -> str:
        """运行时环境，如 'python', 'node'"""
        ...

    @property
    @abstractmethod
    def file_extension(self) -> str:
        """脚本文件扩展名，如 '.py', '.spec.ts'"""
        ...

    @abstractmethod
    def build_project(self, local_path, product, modules, testcases) -> dict:
        """根据数据库数据生成测试项目

        Args:
            local_path: 本地存放路径
            product: 产品对象
            modules: 模块列表
            testcases: 用例/JobLog 列表

        Returns:
            dict: {"entry": 入口文件路径, "files": [生成的文件列表]}
        """
        ...

    @abstractmethod
    def load_project(self, local_path, product, module, testcase) -> None:
        """从本地项目文件导入脚本到数据库

        Args:
            local_path: 本地项目路径
            product: Product 模型类
            module: Module 模型类
            testcase: TestCase 模型类
        """
        ...

    @abstractmethod
    def get_run_command(self, project_path, options=None) -> list:
        """获取执行命令

        Args:
            project_path: 项目路径
            options: 额外选项

        Returns:
            list: 命令参数列表，如 ['python', '-m', 'pytest', '-vs', '.']
        """
        ...

    @abstractmethod
    def parse_report(self, report_path) -> list:
        """解析测试报告，返回标准化结果

        Args:
            report_path: 报告文件路径

        Returns:
            list[dict]: [{"case_id": ..., "status": pass/fail, "message": ...}]
        """
        ...

    @abstractmethod
    def get_project_structure(self) -> dict:
        """返回框架的项目结构描述

        Returns:
            dict: 目录结构描述，用于前端展示和 Git 仓库约定
        """
        ...

    @abstractmethod
    def generate_template(self, testcase) -> str:
        """根据用例步骤生成框架特定的脚本模板

        Args:
            testcase: TestCase 对象

        Returns:
            str: 脚本模板内容
        """
        ...

    def validate_script(self, script: str, testcase_steps: list = None) -> dict:
        """验证脚本质量，返回检查结果

        包含语法检查、静态分析、语义覆盖率等维度。
        子类可覆盖此方法实现框架特定的检查逻辑。

        Args:
            script: 脚本内容
            testcase_steps: 用例步骤列表（可选，用于语义覆盖率检查）

        Returns:
            dict: {
                "syntax_passed": bool,  # 语法检查是否通过
                "syntax_errors": list,  # 语法错误列表
                "static_score": int,    # 静态分析评分(0-100)
                "static_issues": list,  # 静态分析问题列表
                "semantic_coverage": float,  # 语义覆盖率(0-1)
                "overall_score": int,   # 综合评分(0-100)
                "quality_level": str,   # 质量等级(excellent/good/fair/poor)
                "suggestions": list,    # 改进建议
            }
        """
        return {
            "syntax_passed": True,
            "syntax_errors": [],
            "static_score": 0,
            "static_issues": [],
            "semantic_coverage": 0.0,
            "overall_score": 0,
            "quality_level": "poor",
            "suggestions": ["当前框架未实现脚本质量检查"],
        }
