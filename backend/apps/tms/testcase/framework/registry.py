# -*- coding: utf-8 -*-
"""
框架组件注册表
"""

FRAMEWORK_COMPONENTS = {
    "pytest": {
        "runtime": "python",
        "entry_file": "main.py",
        "config_files": ["pytest.ini", "conftest.py"],
        "report_format": "junit-xml",
        "components_path": "framework/pytest/",
        "available_fixtures": ["api_client", "authenticated_client", "base_url", "config", "env_config"],
        "available_assertions": ["assert_response", "assert_json_contains", "assert_json_value"],
        "available_clients": ["ApiClient"],
    },
    "playwright": {
        "runtime": "node",
        "entry_file": None,
        "config_files": ["playwright.config.ts", "package.json", "tsconfig.json"],
        "report_format": "json",
        "components_path": "framework/playwright/",
        "install_command": "npm install",
        "available_fixtures": ["authenticatedPage"],
        "available_assertions": ["expect"],
        "available_clients": ["ApiClient"],
        "available_pages": ["BasePage"],
    },
}


def get_framework_config(framework_type: str) -> dict:
    """获取框架组件配置"""
    return FRAMEWORK_COMPONENTS.get(framework_type, {})
