# -*- coding: utf-8 -*-
"""
Pytest hooks
提供报告采集、自定义标记注册等
"""

import pytest
import json
import os


def pytest_configure(config):
    """注册自定义标记"""
    config.addinivalue_line("markers", "api: 接口测试")
    config.addinivalue_line("markers", "ui: UI测试")
    config.addinivalue_line("markers", "protocol: 协议测试")
    config.addinivalue_line("markers", "performance: 性能测试")


def pytest_runtest_makereport(item, call):
    """采集测试结果，写入结果文件供 YuanTest 平台读取"""
    if call.when == "call":
        result_file = os.getenv("YUANTEST_RESULT_FILE")
        if result_file:
            result = {
                "nodeid": item.nodeid,
                "name": item.name,
                "outcome": call.excinfo is None and "passed" or "failed",
                "duration": call.duration,
            }
            if call.excinfo:
                result["message"] = str(call.excinfo.value)

            with open(result_file, "a", encoding="utf-8") as f:
                f.write(json.dumps(result, ensure_ascii=False) + "\n")
