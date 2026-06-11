# -*- coding: utf-8 -*-
"""
测试项目构建/加载
根据产品的 framework_type 使用对应的框架适配器
"""

from .adapters.registry import get_adapter


def build_project(local_path, product, modules, testcases):
    """根据产品的框架类型，使用对应适配器生成测试项目

    Args:
        local_path: 本地存放路径
        product: 产品对象
        modules: 模块列表
        testcases: 用例/JobLog 列表

    Returns:
        dict: {"entry": 入口文件路径, "files": [生成的文件列表]}
    """
    framework_type = getattr(product, 'framework_type', 'pytest')
    adapter = get_adapter(framework_type)
    return adapter.build_project(local_path, product, modules, testcases)


def load_project(local_path, product, module, testcase):
    """根据产品的框架类型，使用对应适配器导入脚本

    Args:
        local_path: 本地项目路径
        product: Product 模型类
        module: Module 模型类
        testcase: TestCase 模型类
    """
    # 从产品实例获取 framework_type，若传入的是模型类则默认 pytest
    if hasattr(product, 'framework_type'):
        framework_type = product.framework_type
    else:
        framework_type = 'pytest'
    adapter = get_adapter(framework_type)
    return adapter.load_project(local_path, product, module, testcase)


# ========== 向后兼容 ==========

def build_pytest_project(local_path, testcases):
    """兼容旧调用：根据选择的用例信息，在本地生成pytest测试项目

    Args:
        local_path: 本地存放路径（临时）
        testcases: JobLog列表
    """
    if not testcases:
        return
    product = testcases[0].product
    return build_project(local_path, product, None, testcases)


def load_pytest_project(local_path, product, module, testcase):
    """兼容旧调用：从本地目录导入脚本到数据库"""
    return load_project(local_path, product, module, testcase)
