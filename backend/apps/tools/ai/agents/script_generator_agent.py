# -*- coding: utf-8 -*-
"""
脚本生成智能体
根据测试用例数据生成可执行的自动化测试脚本
支持多种测试框架（pytest、playwright 等）
"""

import json

from ..base_agent import BaseAgent
from ..tool_registry import ToolRegistry


class ScriptGeneratorAgent(BaseAgent):
    """脚本生成智能体

    支持多框架脚本生成，通过 config 中的 framework_type 决定使用哪个框架的提示词。
    已启用动态上下文预注入和 Plan-Execute 模式。
    """

    def __init__(self, tool_registry: ToolRegistry, config: dict = None):
        super().__init__(tool_registry, config)
        self.framework_type = self.config.get("framework_type", "pytest")

    def get_system_prompt(self) -> str:
        """根据框架类型选择提示词"""
        from apps.tms.testcase.templates.registry import get_system_prompt
        return get_system_prompt(self.framework_type)

    def get_tool_names(self):
        """ScriptGeneratorAgent 可用的工具"""
        return ["query_objects"]

    async def get_dynamic_context(self, user=None) -> str:
        """动态上下文：预取框架配置和可用组件"""
        context_parts = []

        # 1. 框架运行时信息
        try:
            from apps.tms.testcase.framework.registry import get_framework_config
            fw_config = get_framework_config(self.framework_type)
            if fw_config:
                context_parts.append(
                    "## 框架运行时信息\n" + json.dumps(fw_config, ensure_ascii=False, indent=2)
                )
        except Exception:
            pass

        # 2. 业务框架配置（TestFramework 模型）
        try:
            from apps.tms.testcase.models import TestFramework
            frameworks = list(TestFramework.objects.filter(
                framework_type=self.framework_type
            ).values("name", "test_type", "base_imports", "env_vars"))
            if frameworks:
                context_parts.append(
                    "## 业务框架配置\n" + json.dumps(frameworks, ensure_ascii=False, indent=2)
                )
        except Exception:
            pass

        return "\n\n".join(context_parts)

    # Plan-Execute 由提示词驱动，不再使用关键词匹配

    def get_max_iterations(self) -> int:
        """脚本生成最多 8 次迭代"""
        config_val = self.config.get("max_iterations")
        if config_val is not None:
            return int(config_val)
        return 8
