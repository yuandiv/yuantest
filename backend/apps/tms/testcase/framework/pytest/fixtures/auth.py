# -*- coding: utf-8 -*-
"""
登录/鉴权 fixture
"""

import pytest
import os
from framework.pytest.api.client import ApiClient


@pytest.fixture(scope="session")
def api_client(base_url):
    """创建 API 客户端"""
    return ApiClient(base_url)


@pytest.fixture(scope="session")
def authenticated_client(api_client):
    """已认证的 API 客户端

    从环境变量读取用户名和密码，自动登录并设置 Token。
    环境变量：
        TEST_USERNAME: 测试用户名（默认 admin）
        TEST_PASSWORD: 测试密码（默认 admin123）
    """
    username = os.getenv("TEST_USERNAME", "admin")
    password = os.getenv("TEST_PASSWORD", "admin123")

    response = api_client.post("/api/login", json={
        "username": username,
        "password": password,
    })

    if response.status_code == 200:
        data = response.json()
        token = data.get("token") or data.get("access")
        if token:
            api_client.set_token(token)

    return api_client
