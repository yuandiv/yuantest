# -*- coding: utf-8 -*-
"""
框架提示词注册表
根据框架类型获取对应的系统提示词
"""

from .pytest.system_prompt import PytestPromptBuilder
from .playwright.system_prompt import PlaywrightPromptBuilder

PROMPT_REGISTRY = {
    "pytest": PytestPromptBuilder,
    "playwright": PlaywrightPromptBuilder,
}


def register_prompt(framework_type, cls):
    """注册框架提示词构建器"""
    PROMPT_REGISTRY[framework_type] = cls


def get_system_prompt(framework_type):
    """获取框架对应的系统提示词

    Args:
        framework_type: 框架类型标识，如 'pytest', 'playwright'

    Returns:
        str: 系统提示词内容

    Raises:
        ValueError: 不支持的框架类型
    """
    cls = PROMPT_REGISTRY.get(framework_type)
    if not cls:
        raise ValueError(f"无对应提示词: {framework_type}，当前支持: {list(PROMPT_REGISTRY.keys())}")
    return cls().build()
