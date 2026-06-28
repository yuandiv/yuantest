# -*- coding: utf-8 -*-
"""
智能体编排器
统一管理智能体实例，提供共享的 ToolRegistry 和 MCPClientManager
"""

import logging
from typing import AsyncGenerator, Optional

from asgiref.sync import sync_to_async

from .tool_registry import ToolRegistry, get_default_registry
from .mcp_manager import MCPClientManager
from .agents import GenericAgent
from .langgraph_agent import LangGraphAgent

logger = logging.getLogger(__name__)


class AgentService:
    """
    智能体编排器

    职责：
    1. 管理共享的 ToolRegistry 和 MCPClientManager
    2. 根据 agent_id 查询数据库并创建智能体实例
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

    async def get_agent(self, agent_id: str, config: dict = None):
        """
        获取智能体实例

        Args:
            agent_id: 智能体唯一ID（UUID，从数据库查询）
            config: LLM 配置

        Returns:
            GenericAgent 实例
        """
        config = config or {}

        # 从数据库查找智能体配置
        from .models import AiAgentConfig
        try:
            db_config = await sync_to_async(AiAgentConfig.objects.get)(agent_id=agent_id)
        except (AiAgentConfig.DoesNotExist, ValueError):
            # agent_id 无效或不存在，回退到 chat 智能体
            db_config = await sync_to_async(AiAgentConfig.objects.filter(is_builtin=True).first)()
            if not db_config:
                # 极低概率：数据库完全没有数据时，创建一个空配置
                db_config = AiAgentConfig(
                    name="通用助手",
                    system_prompt="你是测试管理系统 AI 助手。",
                    allowed_tools=[],
                    max_iterations=10,
                )

        # 将 DB 配置注入 config
        if "max_iterations" not in config:
            config["max_iterations"] = db_config.max_iterations

        # 使用 LangGraph 驱动的 Agent（P0 优化：替代原 GenericAgent）
        # LangGraphAgent 继承 BaseAgent，复用 prompt 构建逻辑，
        # 执行循环交给 LangGraph StateGraph（Plan-Execute 分离 + 并行工具 + 状态持久化 + HITL）
        agent = LangGraphAgent(
            tool_registry=self._tool_registry,
            config=config,
            db_config=db_config,
        )
        return agent

    async def run_agent(self, agent_id: str, messages: list, config: dict, user=None) -> AsyncGenerator:
        """统一运行入口：根据 agent_id 查找并运行智能体"""
        agent = await self.get_agent(agent_id, config)
        async for chunk in agent.call_llm_with_agent_loop(messages, user=user):
            yield chunk

    def list_agents(self) -> list:
        """列出所有可用智能体，从数据库读取"""
        try:
            from .models import AiAgentConfig
            configs = AiAgentConfig.objects.filter(enabled=True).order_by("order", "id")
            if configs.exists():
                return [
                    {
                        "id": c.id,
                        "agent_id": str(c.agent_id),
                        "name": c.name,
                        "description": c.description,
                        "max_rounds": c.max_rounds,
                        "max_iterations": c.max_iterations,
                        "is_builtin": c.is_builtin,
                    }
                    for c in configs
                ]
        except Exception:
            pass

        # fallback 到硬编码默认值
        return [
            {"id": 0, "agent_id": "", "name": "通用助手", "description": "日常查询、操作和分析", "max_rounds": 20, "max_iterations": 12, "is_builtin": True},
            {"id": 1, "agent_id": "", "name": "缺陷分析师", "description": "分析缺陷分布、根因和趋势", "max_rounds": 20, "max_iterations": 10, "is_builtin": True},
            {"id": 2, "agent_id": "", "name": "需求分析师", "description": "对需求进行多维度质量分析", "max_rounds": 20, "max_iterations": 10, "is_builtin": True},
            {"id": 3, "agent_id": "", "name": "测试规划师", "description": "基于需求生成结构化测试计划", "max_rounds": 20, "max_iterations": 10, "is_builtin": True},
            {"id": 4, "agent_id": "", "name": "脚本生成器", "description": "根据用例生成自动化测试脚本", "max_rounds": 20, "max_iterations": 8, "is_builtin": True},
            {"id": 5, "agent_id": "", "name": "测试设计生成器", "description": "基于需求使用ISTQB方法论生成结构化测试设计", "max_rounds": 20, "max_iterations": 10, "is_builtin": True},
            {"id": 6, "agent_id": "", "name": "用例生成器", "description": "根据测试设计批量生成测试用例", "max_rounds": 20, "max_iterations": 15, "is_builtin": True},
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
