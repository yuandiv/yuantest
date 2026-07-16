# -*- coding: utf-8 -*-
"""
测试框架适配器注册表
"""

from .pytest_adapter import PytestAdapter
from .playwright_adapter import PlaywrightAdapter
from .robot_adapter import RobotAdapter
from .cypress_adapter import CypressAdapter

ADAPTER_REGISTRY = {
    "pytest": PytestAdapter,
    "playwright": PlaywrightAdapter,
    "robot": RobotAdapter,
    "cypress": CypressAdapter,
}


def get_adapter(framework_type: str):
    """获取框架适配器实例

    Args:
        framework_type: 框架类型标识

    Returns:
        FrameworkAdapter 实例

    Raises:
        ValueError: 不支持的框架类型
    """
    cls = ADAPTER_REGISTRY.get(framework_type)
    if not cls:
        raise ValueError(f"不支持的测试框架: {framework_type}，当前支持: {list(ADAPTER_REGISTRY.keys())}")
    return cls()
