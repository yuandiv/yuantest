# -*- coding: utf-8 -*-
"""
环境切换 fixture
"""

import pytest
from framework.common.config import Config


@pytest.fixture(scope="session")
def env_config():
    """环境配置 fixture"""
    return Config()
