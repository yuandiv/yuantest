# -*- coding: utf-8 -*-
"""
LangGraph 图构建器
构建 StateGraph，配置条件边、HITL 中断、AsyncSqliteSaver 状态持久化

图结构：
    START → router → (need_planning?)
                      ├── yes → planner → [interrupt if dangerous] → executor
                      └── no  → executor
    executor → reflector → (finished?)
                            ├── yes → END
                            └── no  → executor (循环)
"""

import asyncio
import logging
import os
from typing import Optional

from django.conf import settings
from langgraph.checkpoint.base import BaseCheckpointSaver
from langgraph.checkpoint.sqlite.aio import AsyncSqliteSaver
from langgraph.graph import END, START, StateGraph

from .nodes import executor_node, planner_node, reflector_node, router_node
from .state import AgentState

logger = logging.getLogger(__name__)


def _get_sqlite_path() -> str:
    """获取 LangGraph 状态持久化的 SQLite 路径"""
    media_root = getattr(settings, "MEDIA_ROOT", os.path.join(settings.BASE_DIR, "media"))
    graph_dir = os.path.join(str(media_root), "langgraph")
    os.makedirs(graph_dir, exist_ok=True)
    return os.path.join(graph_dir, "checkpoints.sqlite3")


class LazyAsyncCheckpointer(BaseCheckpointSaver):
    """
    惰性异步 checkpointer 包装器

    AsyncSqliteSaver 需要在异步上下文中初始化（依赖 aiosqlite），
    但图的 compile() 可能在同步上下文中被调用。
    此包装器在首次异步方法被调用时才真正初始化 AsyncSqliteSaver，
    之后的调用全部代理给内部实例。
    """

    def __init__(self):
        self._inner: Optional[AsyncSqliteSaver] = None
        self._init_lock = asyncio.Lock()
        self._db_path = _get_sqlite_path()

    async def _ensure_inner(self):
        """确保内部 AsyncSqliteSaver 已初始化（线程安全）"""
        if self._inner is None:
            async with self._init_lock:
                if self._inner is None:
                    import aiosqlite
                    # 直接创建 aiosqlite 连接并保持长期持有
                    # AsyncSqliteSaver 接受一个已打开的 aiosqlite 连接
                    conn = await aiosqlite.connect(self._db_path)
                    self._inner = AsyncSqliteSaver(conn=conn)
                    # 调用 setup 初始化表结构
                    await self._inner.setup()
                    logger.info(f"LangGraph AsyncSqliteSaver 惰性初始化完成: {self._db_path}")
        return self._inner

    async def aput(self, config, checkpoint, metadata, new_versions):
        inner = await self._ensure_inner()
        return await inner.aput(config, checkpoint, metadata, new_versions)

    async def aput_writes(self, config, writes, task_id):
        inner = await self._ensure_inner()
        return await inner.aput_writes(config, writes, task_id)

    async def aget_tuple(self, config):
        inner = await self._ensure_inner()
        return await inner.aget_tuple(config)

    async def aget(self, config):
        inner = await self._ensure_inner()
        return await inner.aget(config)

    def put(self, config, checkpoint, metadata, new_versions):
        raise NotImplementedError("LazyAsyncCheckpointer 仅支持异步操作")

    def put_writes(self, config, writes, task_id):
        raise NotImplementedError("LazyAsyncCheckpointer 仅支持异步操作")

    def get_tuple(self, config):
        raise NotImplementedError("LazyAsyncCheckpointer 仅支持异步操作")

    def get(self, config):
        raise NotImplementedError("LazyAsyncCheckpointer 仅支持异步操作")


# 全局 checkpointer 和已编译图
_lazy_checkpointer: Optional[LazyAsyncCheckpointer] = None
_compiled_graph = None


def get_checkpointer() -> LazyAsyncCheckpointer:
    """获取全局惰性 checkpointer 实例（单例）"""
    global _lazy_checkpointer
    if _lazy_checkpointer is None:
        _lazy_checkpointer = LazyAsyncCheckpointer()
    return _lazy_checkpointer


def _should_plan(state: AgentState) -> str:
    """条件边：router → planner / executor"""
    if state.get("need_planning"):
        return "planner"
    return "executor"


def _is_finished(state: AgentState) -> str:
    """条件边：reflector → END / executor"""
    if state.get("finished"):
        return END
    if state.get("error"):
        return END
    if state.get("cancelled"):
        return END
    return "executor"


def build_agent_graph():
    """
    构建 Agent StateGraph

    特性：
    1. router 条件边：简单任务直奔 executor，复杂任务先 planner
    2. interrupt_before=["planner"]：计划涉及危险操作时暂停等待人工确认
    3. reflector 条件边：完成→END，未完成→executor 循环
    4. LazyAsyncCheckpointer：状态自动持久化（异步初始化），支持中断恢复
    """
    global _compiled_graph

    if _compiled_graph is not None:
        return _compiled_graph

    workflow = StateGraph(AgentState)

    # 添加节点
    workflow.add_node("router", router_node)
    workflow.add_node("planner", planner_node)
    workflow.add_node("executor", executor_node)
    workflow.add_node("reflector", reflector_node)

    # 添加边
    workflow.add_edge(START, "router")

    # router 条件边
    workflow.add_conditional_edges(
        "router",
        _should_plan,
        {
            "planner": "planner",
            "executor": "executor",
        },
    )

    # planner → executor（planner 后总是进入 executor）
    # interrupt_before="planner" 实现计划确认的 HITL
    workflow.add_edge("planner", "executor")

    # executor → reflector
    workflow.add_edge("executor", "reflector")

    # reflector 条件边：完成→END，未完成→executor
    workflow.add_conditional_edges(
        "reflector",
        _is_finished,
        {
            END: END,
            "executor": "executor",
        },
    )

    # 编译图，配置 checkpointer 和 interrupt
    checkpointer = get_checkpointer()
    _compiled_graph = workflow.compile(
        checkpointer=checkpointer,
        interrupt_before=["planner"],  # 计划生成后暂停，等待人工确认（仅危险操作场景）
    )

    logger.info("LangGraph Agent 图构建完成")
    return _compiled_graph


def get_compiled_graph():
    """获取已编译的图（单例）"""
    if _compiled_graph is None:
        return build_agent_graph()
    return _compiled_graph


async def close_checkpointer():
    """关闭 checkpointer 连接（应用关闭时调用）"""
    global _lazy_checkpointer
    if _lazy_checkpointer and _lazy_checkpointer._inner:
        try:
            # AsyncSqliteSaver 没有显式 close，依赖 GC 释放 aiosqlite 连接
            _lazy_checkpointer._inner = None
        except Exception:
            pass
    _lazy_checkpointer = None
