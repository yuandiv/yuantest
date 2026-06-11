# -*- coding: utf-8 -*-
"""
Pytest 基础 conftest
提供环境注入、日志等通用 fixture
"""

import pytest
import os
from framework.common.config import Config


@pytest.fixture(scope="session")
def config():
    """加载环境配置"""
    return Config()


@pytest.fixture(scope="session")
def base_url(config):
    """基础 URL"""
    return config.base_url


@pytest.fixture(autouse=True)
def log_test_info(request):
    """自动记录测试信息"""
    test_name = request.node.name
    print(f"\n{'='*60}")
    print(f"执行测试: {test_name}")
    print(f"{'='*60}")
