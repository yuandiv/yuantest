# -*- coding: utf-8 -*-
"""
HTTP API 客户端封装
"""

import requests


class ApiClient:
    """HTTP API 客户端

    封装 requests.Session，提供便捷的 HTTP 方法和管理功能。
    """

    def __init__(self, base_url, timeout=30):
        self.base_url = base_url.rstrip("/")
        self.timeout = timeout
        self.session = requests.Session()

    def set_token(self, token):
        """设置 Bearer Token 认证"""
        self.session.headers.update({"Authorization": f"Bearer {token}"})

    def set_header(self, key, value):
        """设置自定义请求头"""
        self.session.headers.update({key: value})

    def get(self, path, **kwargs):
        """GET 请求"""
        return self.session.get(
            f"{self.base_url}{path}",
            timeout=kwargs.pop("timeout", self.timeout),
            **kwargs
        )

    def post(self, path, **kwargs):
        """POST 请求"""
        return self.session.post(
            f"{self.base_url}{path}",
            timeout=kwargs.pop("timeout", self.timeout),
            **kwargs
        )

    def put(self, path, **kwargs):
        """PUT 请求"""
        return self.session.put(
            f"{self.base_url}{path}",
            timeout=kwargs.pop("timeout", self.timeout),
            **kwargs
        )

    def delete(self, path, **kwargs):
        """DELETE 请求"""
        return self.session.delete(
            f"{self.base_url}{path}",
            timeout=kwargs.pop("timeout", self.timeout),
            **kwargs
        )

    def close(self):
        """关闭会话"""
        self.session.close()
