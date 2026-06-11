# -*- coding: utf-8 -*-
"""
接口测试断言库
"""


def assert_response(response, status_code=200, message=""):
    """断言响应状态码

    Args:
        response: requests.Response 对象
        status_code: 预期状态码
        message: 附加错误信息
    """
    assert response.status_code == status_code, (
        f"预期状态码 {status_code}，实际 {response.status_code}。"
        f"响应内容: {response.text[:500]}。{message}"
    )


def assert_json_contains(response, key, message=""):
    """断言响应 JSON 包含指定字段

    Args:
        response: requests.Response 对象
        key: 字段名（支持嵌套，如 'data.user.name'）
        message: 附加错误信息
    """
    data = response.json()
    keys = key.split(".")
    current = data
    for k in keys:
        assert k in current, f"响应 JSON 中未包含字段 '{key}'。当前数据: {data}。{message}"
        current = current[k]


def assert_json_value(response, key, expected, message=""):
    """断言响应 JSON 指定字段的值

    Args:
        response: requests.Response 对象
        key: 字段名
        expected: 预期值
        message: 附加错误信息
    """
    data = response.json()
    keys = key.split(".")
    current = data
    for k in keys:
        assert k in current, f"响应 JSON 中未包含字段 '{key}'。{message}"
        current = current[k]
    assert current == expected, (
        f"字段 '{key}' 预期值 {expected}，实际值 {current}。{message}"
    )
