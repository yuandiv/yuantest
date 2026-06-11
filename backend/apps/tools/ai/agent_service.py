# -*- coding: utf-8 -*-
"""
智能体编排器
统一管理智能体实例，提供共享的 ToolRegistry 和 MCPClientManager
"""

import logging
from typing import AsyncGenerator, Optional

from .tool_registry import ToolRegistry, get_default_registry
from .mcp_manager import MCPClientManager
from .agents import AGENT_REGISTRY

logger = logging.getLogger(__name__)


class AgentService:
    """
    智能体编排器

    职责：
    1. 管理共享的 ToolRegistry 和 MCPClientManager
    2. 根据类型创建和缓存智能体实例
    3. 提供统一的调用入口
    """

    def __init__(self):
        self._tool_registry = get_default_registry()
        self._mcp_manager = MCPClientManager()
        self._agents = {}

    @property
    def tool_registry(self) -> ToolRegistry:
        return self._tool_registry

    @property
    def mcp_manager(self) -> MCPClientManager:
        return self._mcp_manager

    def get_agent(self, agent_type: str, config: dict = None):
        """
        获取智能体实例

        Args:
            agent_type: 智能体类型 (chat/test_planner/script_generator/bug_analyzer)
            config: LLM 配置

        Returns:
            BaseAgent 实例
        """
        # 默认使用 chat 智能体
        if not agent_type or agent_type not in AGENT_REGISTRY:
            agent_type = "chat"

        # 创建带配置的实例（每次可能配置不同，不缓存）
        agent_class = AGENT_REGISTRY[agent_type]
        agent = agent_class(
            tool_registry=self._tool_registry,
            config=config or {},
        )
        return agent

    async def run_chat(self, messages: list, config: dict, user=None) -> AsyncGenerator:
        """运行通用对话"""
        agent = self.get_agent("chat", config)
        async for chunk in agent.call_llm_with_agent_loop(messages, user=user):
            yield chunk

    async def run_test_plan(self, messages: list, config: dict, user=None) -> AsyncGenerator:
        """运行测试规划"""
        agent = self.get_agent("test_planner", config)
        async for chunk in agent.call_llm_with_agent_loop(messages, user=user):
            yield chunk

    async def run_script_generate(self, messages: list, config: dict, user=None) -> AsyncGenerator:
        """运行脚本生成"""
        agent = self.get_agent("script_generator", config)
        async for chunk in agent.call_llm_with_agent_loop(messages, user=user):
            yield chunk

    async def run_bug_analysis(self, messages: list, config: dict, user=None) -> AsyncGenerator:
        """运行缺陷分析"""
        agent = self.get_agent("bug_analyzer", config)
        async for chunk in agent.call_llm_with_agent_loop(messages, user=user):
            yield chunk

    async def run_requirement_analysis(self, messages: list, config: dict, user=None) -> AsyncGenerator:
        """运行需求分析"""
        agent = self.get_agent("requirement_analyzer", config)
        async for chunk in agent.call_llm_with_agent_loop(messages, user=user):
            yield chunk

    async def run_design_generate(self, messages: list, config: dict, user=None) -> AsyncGenerator:
        """运行测试设计生成"""
        agent = self.get_agent("design_generator", config)
        async for chunk in agent.call_llm_with_agent_loop(messages, user=user):
            yield chunk

    async def run_case_generate(self, messages: list, config: dict, user=None) -> AsyncGenerator:
        """运行测试用例生成"""
        agent = self.get_agent("case_generator", config)
        async for chunk in agent.call_llm_with_agent_loop(messages, user=user):
            yield chunk

    async def run_agent(self, agent_type: str, messages: list, config: dict, user=None) -> AsyncGenerator:
        """统一运行入口"""
        agent = self.get_agent(agent_type, config)
        async for chunk in agent.call_llm_with_agent_loop(messages, user=user):
            yield chunk

    def list_agents(self) -> list:
        """列出所有可用智能体，优先从数据库读取"""
        try:
            from .models import AiAgentConfig
            configs = AiAgentConfig.objects.filter(enabled=True).order_by("id")
            if configs.exists():
                return [
                    {
                        "type": c.agent_type,
                        "name": c.name,
                        "description": c.description,
                        "max_rounds": c.max_rounds,
                        "max_iterations": c.max_iterations,
                    }
                    for c in configs
                ]
        except Exception:
            pass

        # fallback 到硬编码默认值
        return [
            {"type": "chat", "name": "通用助手", "description": "日常查询、操作和分析", "max_rounds": 20, "max_iterations": 12},
            {"type": "test_planner", "name": "测试规划师", "description": "基于需求生成结构化测试计划", "max_rounds": 20, "max_iterations": 10},
            {"type": "script_generator", "name": "脚本生成器", "description": "根据用例生成 pytest 自动化测试脚本", "max_rounds": 20, "max_iterations": 10},
            {"type": "bug_analyzer", "name": "缺陷分析师", "description": "分析缺陷分布、根因和趋势", "max_rounds": 20, "max_iterations": 10},
            {"type": "requirement_analyzer", "name": "需求分析师", "description": "对需求进行多维度质量分析，包括完整性、一致性、可测试性、隐含需求挖掘等", "max_rounds": 20, "max_iterations": 10},
            {"type": "design_generator", "name": "测试设计生成器", "description": "基于需求使用ISTQB方法论生成结构化测试设计", "max_rounds": 20, "max_iterations": 10},
            {"type": "case_generator", "name": "用例生成器", "description": "根据测试设计批量生成测试用例", "max_rounds": 20, "max_iterations": 15},
        ]

    async def init_mcp(self):
        """初始化 MCP 连接（从数据库加载配置）"""
        await self._mcp_manager.load_from_database()
        # 将 MCP 工具注册到 ToolRegistry
        mcp_tools = self._mcp_manager.get_all_tools_definition()
        if mcp_tools:
            # 创建临时 registry 合并 MCP 工具
            mcp_registry = ToolRegistry()
            mcp_manager = self._mcp_manager

            for tool_def in mcp_tools:
                func = tool_def["function"]

                # 创建异步 handler 闭包
                def _make_handler(tool_name):
                    async def handler(args, user=None):
                        return await mcp_manager.execute_mcp_tool(tool_name, args)
                    return handler

                mcp_registry.register(
                    name=func["name"],
                    description=func["description"],
                    parameters=func["parameters"],
                    handler=_make_handler(func["name"]),
                    category="mcp",
                )
            self._tool_registry.merge(mcp_registry)
            logger.info(f"已注册 {len(mcp_tools)} 个 MCP 工具")


# 全局 AgentService 实例
_agent_service = None


def get_agent_service() -> AgentService:
    """获取全局 AgentService 实例"""
    global _agent_service
    if _agent_service is None:
        _agent_service = AgentService()
    return _agent_service
