# -*- coding: utf-8 -*-
"""
多环境配置管理
框架无关的通用配置类，从环境变量或 YuanTest 平台注入的 TEST_CONFIG 读取
"""

import os
import json


class Config:
    """多环境配置管理

    优先级：TEST_CONFIG 环境变量 > 单独环境变量 > 默认值
    """

    def __init__(self):
        config_json = os.getenv("TEST_CONFIG")
        self._config = json.loads(config_json) if config_json else {}

    @property
    def base_url(self):
        return self._config.get("base_url", os.getenv("API_BASE_URL", "http://localhost:8000"))

    @property
    def timeout(self):
        return self._config.get("timeout", 30)

    @property
    def env_name(self):
        return self._config.get("env_name", os.getenv("TEST_ENV", "dev"))

    def get(self, key, default=None):
        """获取配置项"""
        return self._config.get(key, default)

    def __repr__(self):
        return f"Config(env={self.env_name}, base_url={self.base_url})"
