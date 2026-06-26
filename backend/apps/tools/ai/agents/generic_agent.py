# -*- coding: utf-8 -*-
"""
通用智能体
所有智能体共享同一个类，行为由数据库配置（AiAgentConfig）驱动
"""

import logging
from typing import List, Optional

from ..base_agent import BaseAgent

logger = logging.getLogger(__name__)


class GenericAgent(BaseAgent):
    """通用智能体 — 所有行为由数据库 AiAgentConfig 驱动"""

    def __init__(self, tool_registry, config: dict = None, db_config=None):
        """
        Args:
            tool_registry: 工具注册表
            config: 运行时配置（LLM 配置等）
            db_config: AiAgentConfig 模型实例，提供持久化的智能体配置
        """
        super().__init__(tool_registry, config)
        self._db_system_prompt = db_config.system_prompt if db_config else ""
        self._allowed_tools = db_config.allowed_tools if db_config else None

    def get_system_prompt(self) -> str:
        """返回系统提示词，优先级：运行时注入 > 动态加载 > DB 存储"""
        # 1. 运行时 config 传入了 system_prompt（调用方注入）
        if self.config.get("system_prompt"):
            return self.config["system_prompt"]

        # 2. 如果传入了 framework_type，尝试从模板注册表动态加载提示词
        if self.config.get("framework_type"):
            from apps.tms.testcase.templates.registry import get_system_prompt as get_fw_prompt
            try:
                return get_fw_prompt(self.config["framework_type"])
            except Exception:
                pass

        # 3. 返回数据库存储的提示词
        return self._db_system_prompt

    def get_tool_names(self) -> Optional[List[str]]:
        """
        返回可用工具列表
        None = 全部工具可用
        [] = 无工具
        [...] = 仅限列表中工具
        """
        if not self._allowed_tools:
            return None
        return self._allowed_tools

    def get_max_iterations(self) -> int:
        """优先从 config 读取，其次从 DB 配置"""
        config_val = self.config.get("max_iterations")
        if config_val is not None:
            return int(config_val)
        return 10

    async def get_dynamic_context(self, user=None) -> str:
        """通用动态上下文：预取产品/模块/枚举数据，减少 LLM 查询轮次"""
        from ..function_tools import _get_model, _get_enum_map

        context_parts = []

        try:
            Product = _get_model("product")
            if Product:
                products = list(Product.objects.values("id", "name")[:20])
                if products:
                    lines = [f"  - {p['name']} (ID: {p['id']})" for p in products]
                    context_parts.append("### 产品列表\n" + "\n".join(lines))

                    Module = _get_model("module")
                    if Module:
                        for p in products[:10]:
                            modules = list(Module.objects.filter(
                                product_id=p["id"]
                            ).values("id", "name")[:20])
                            if modules:
                                m_lines = [f"  - {m['name']} (ID: {m['id']})" for m in modules]
                                context_parts.append(
                                    f"### 产品「{p['name']}」的模块\n" + "\n".join(m_lines)
                                )

                    Version = _get_model("version")
                    if Version:
                        for p in products[:5]:
                            versions = list(Version.objects.filter(
                                product_id=p["id"]
                            ).values("id", "name")[:10])
                            if versions:
                                v_lines = [f"  - {v['name']} (ID: {v['id']})" for v in versions]
                                context_parts.append(
                                    f"### 产品「{p['name']}」的版本\n" + "\n".join(v_lines)
                                )
        except Exception:
            pass

        # 常用枚举映射
        try:
            enum_lines = []
            common_dicts = {
                "缺陷状态": "tms_bug_status",
                "需求状态": "pms_req_status",
                "用例级别": "tms_tc_level",
                "用例类型": "tms_tc_type",
            }
            for label, dict_type in common_dicts.items():
                enum_map = _get_enum_map(dict_type)
                if enum_map:
                    options = ", ".join(f"{v}={l}" for v, l in enum_map.items())
                    enum_lines.append(f"  - {label}({dict_type}): {options}")
            if enum_lines:
                context_parts.append("### 常用枚举映射\n" + "\n".join(enum_lines))
        except Exception:
            pass

        return "\n\n".join(context_parts) if context_parts else ""
