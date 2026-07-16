# -*- coding: utf-8 -*-
"""
工具注册中心
集中管理 AI 可调用的工具，支持动态注册和执行
"""

import asyncio
import json
import logging
import time
from typing import Any, Callable, Dict, List, Optional

from asgiref.sync import sync_to_async

logger = logging.getLogger(__name__)


class ToolRegistry:
    """工具注册中心，管理所有 AI 可调用的工具"""

    def __init__(self):
        self._tools: Dict[str, Dict] = {}

    def register(self, name: str, description: str, parameters: Dict, handler: Callable,
                 category: str = "general", dangerous: bool = False):
        """
        注册工具

        Args:
            name: 工具名称（唯一标识）
            description: 工具描述
            parameters: OpenAI Function Calling 格式的参数定义
            handler: 工具执行函数，签名为 handler(arguments: dict, user=None) -> dict
            category: 工具分类（如 query, mutation, analysis）
            dangerous: 是否为危险操作（如删除）
        """
        if name in self._tools:
            logger.warning(f"工具 '{name}' 已存在，将被覆盖")

        self._tools[name] = {
            "name": name,
            "description": description,
            "parameters": parameters,
            "handler": handler,
            "category": category,
            "dangerous": dangerous,
        }
        logger.debug(f"注册工具: {name} (分类: {category})")

    def unregister(self, name: str):
        """取消注册工具"""
        if name in self._tools:
            del self._tools[name]

    def get_tools_definition(self, tool_names: Optional[List[str]] = None) -> List[Dict]:
        """
        获取 OpenAI Function Calling 格式的工具定义列表

        Args:
            tool_names: 指定工具名称列表，None 则返回全部
        """
        tools = []
        source = self._tools
        if tool_names:
            source = {k: v for k, v in self._tools.items() if k in tool_names}

        for name, tool_info in source.items():
            tools.append({
                "type": "function",
                "function": {
                    "name": name,
                    "description": tool_info["description"],
                    "parameters": tool_info["parameters"],
                }
            })
        return tools

    async def execute_tool(self, name: str, arguments: Dict, user=None) -> Dict:
        """
        执行工具（支持同步和异步 handler）

        Args:
            name: 工具名称
            arguments: 工具参数
            user: 当前用户

        Returns:
            工具执行结果字典
        """
        if name not in self._tools:
            return {"error": f"未知工具: {name}，可用工具: {', '.join(self._tools.keys())}"}

        tool_info = self._tools[name]
        handler = tool_info["handler"]

        start_time = time.time()
        try:
            if asyncio.iscoroutinefunction(handler):
                result = await handler(arguments, user=user)
            else:
                result = await sync_to_async(handler)(arguments, user=user)
            elapsed = time.time() - start_time
            logger.info(f"工具执行完成: {name}, 耗时: {elapsed:.2f}s")
            return result
        except Exception as e:
            elapsed = time.time() - start_time
            logger.error(f"工具执行失败: {name}, 耗时: {elapsed:.2f}s, 错误: {e}")
            return {"error": f"工具执行失败: {str(e)}"}

    def list_tools(self, category: Optional[str] = None) -> List[Dict]:
        """
        列出所有已注册工具

        Args:
            category: 按分类过滤
        """
        tools = []
        for name, info in self._tools.items():
            if category and info["category"] != category:
                continue
            tools.append({
                "name": name,
                "description": info["description"],
                "category": info["category"],
                "dangerous": info["dangerous"],
            })
        return tools

    def has_tool(self, name: str) -> bool:
        """检查工具是否已注册"""
        return name in self._tools

    def get_tool_names(self) -> List[str]:
        """获取所有工具名称"""
        return list(self._tools.keys())

    def merge(self, other: 'ToolRegistry', prefix: str = ""):
        """
        合并另一个 ToolRegistry 的工具

        Args:
            other: 另一个 ToolRegistry 实例
            prefix: 工具名前缀（如 mcp__servername__）
        """
        for name, info in other._tools.items():
            prefixed_name = f"{prefix}{name}" if prefix else name
            self.register(
                name=prefixed_name,
                description=info["description"],
                parameters=info["parameters"],
                handler=info["handler"],
                category=info["category"],
                dangerous=info["dangerous"],
            )


# 全局工具注册中心实例
_default_registry = None


def get_default_registry() -> ToolRegistry:
    """获取全局默认工具注册中心"""
    global _default_registry
    if _default_registry is None:
        _default_registry = ToolRegistry()
        _register_builtin_tools(_default_registry)
    return _default_registry


def _register_builtin_tools(registry: ToolRegistry):
    """注册内置工具（精简版：13 个工具）"""
    from .function_tools import (
        _query_objects, _create_objects,
        _update_object, _delete_object, _analyze_data,
        _batch_create,
    )
    from .requirement_tools import _discover_implicit_requirements, _analyze_requirement_change_impact, _check_requirement_duplicates
    from .schema_tools import _get_schema
    from .business_tools import (
        _transition_bug_status, _transition_requirement_status,
        _execute_test_job, _analyze_execution_result,
        _auto_create_bug_from_failure, _analyze_bug_root_cause,
        _trace_matrix, _auto_fix_script, _check_duplicate_bugs,
        _closed_loop_feedback, _llm_analyze_failure, _generate_test_report,
        _deduplicate_testcases, _predict_defect_trend,
    )

    # ===== 1. 查询工具（合并 query_objects + get_object_detail + count_objects）=====
    registry.register(
        name="query_objects",
        description="查询系统对象。通过 action 参数选择操作：list（查询列表，默认）、detail（获取详情，需提供 object_id）、count（统计数量）。可查询的对象类型：product、module、version、requirement、testcase、testplan、testdesign、testreport、bug、job、env、host、node。",
        parameters={
            "type": "object",
            "properties": {
                "action": {
                    "type": "string",
                    "enum": ["list", "detail", "count"],
                    "description": "操作类型：list=查询列表（默认），detail=获取详情，count=统计数量"
                },
                "object_type": {
                    "type": "string",
                    "description": "对象类型，如 testcase、bug、product 等"
                },
                "object_id": {
                    "type": "string",
                    "description": "对象UUID（action=detail 时必填）"
                },
                "filters": {
                    "type": "object",
                    "description": "过滤条件，键为字段名，值为过滤值",
                    "additionalProperties": True
                },
                "fields": {
                    "type": "array",
                    "items": {"type": "string"},
                    "description": "需要返回的字段列表（action=list 时可选）"
                },
                "limit": {
                    "type": "integer",
                    "description": "返回数量限制，默认50（action=list 时有效）",
                    "default": 50
                }
            },
            "required": ["object_type"]
        },
        handler=_query_objects,
        category="query",
    )

    # ===== 2. 创建工具（合并 create_object + smart_create + create_testcase_in_product）=====
    registry.register(
        name="create_objects",
        description="创建系统对象（统一入口）。通过 mode 参数选择创建模式：simple（简单创建，需手动提供关联对象ID）、smart（智能创建，自动通过名称查询关联对象获取ID）、testcase_in_product（在指定产品下创建测试用例，自动补全模块、编号等必填字段，最推荐）。",
        parameters={
            "type": "object",
            "properties": {
                "mode": {
                    "type": "string",
                    "enum": ["simple", "smart", "testcase_in_product"],
                    "description": "创建模式：simple=简单创建（默认），smart=智能创建（自动解析关联对象名称），testcase_in_product=在产品下创建用例（最推荐）"
                },
                "object_type": {
                    "type": "string",
                    "description": "对象类型（mode=simple/smart 时必填），如 testcase、bug、module 等"
                },
                "data": {
                    "type": "object",
                    "description": "对象数据（mode=simple/smart 时使用），外键字段使用 _id 后缀",
                    "additionalProperties": True
                },
                "relation_queries": {
                    "type": "object",
                    "description": "关联对象查询（mode=smart 时使用），键为字段名如 product_name，值为搜索关键词",
                    "additionalProperties": True
                },
                "product_name": {
                    "type": "string",
                    "description": "产品名称（mode=testcase_in_product 时必填）"
                },
                "module_name": {
                    "type": "string",
                    "description": "模块名称（mode=testcase_in_product 时可选，不提供时自动选择）"
                },
                "testcase_data": {
                    "type": "object",
                    "description": "用例数据（mode=testcase_in_product 时必填，只需提供 name）",
                    "additionalProperties": True
                }
            },
            "required": ["mode"]
        },
        handler=_create_objects,
        category="mutation",
    )

    # ===== 3. 批量创建工具 =====
    registry.register(
        name="batch_create",
        description="批量创建同类型对象。当用户需要一次性创建多个对象时使用此工具。单次最多支持50个对象，超出请分批调用。",
        parameters={
            "type": "object",
            "properties": {
                "object_type": {
                    "type": "string",
                    "description": "对象类型（如 testcase, bug, requirement 等）",
                },
                "items": {
                    "type": "array",
                    "items": {"type": "object"},
                    "description": "要创建的对象数据列表，每个元素是一个对象的字段数据",
                },
            },
            "required": ["object_type", "items"],
        },
        handler=_batch_create,
        category="mutation",
    )

    # ===== 4. 更新工具 =====
    registry.register(
        name="update_object",
        description="更新系统对象。通过对象类型和ID更新指定对象的字段值。注意：不能用于修改缺陷/需求的 status 字段，状态变更需使用 transition_bug_status 或 transition_requirement_status。",
        parameters={
            "type": "object",
            "properties": {
                "object_type": {
                    "type": "string",
                    "description": "对象类型"
                },
                "object_id": {
                    "type": "string",
                    "description": "对象的UUID"
                },
                "data": {
                    "type": "object",
                    "description": "需要更新的字段数据",
                    "additionalProperties": True
                }
            },
            "required": ["object_type", "object_id", "data"]
        },
        handler=_update_object,
        category="mutation",
    )

    # ===== 5. 删除工具 =====
    registry.register(
        name="delete_object",
        description="删除系统对象。通过对象类型和ID删除指定对象。此操作不可逆，请谨慎使用。",
        parameters={
            "type": "object",
            "properties": {
                "object_type": {
                    "type": "string",
                    "description": "对象类型"
                },
                "object_id": {
                    "type": "string",
                    "description": "对象的UUID"
                }
            },
            "required": ["object_type", "object_id"]
        },
        handler=_delete_object,
        category="mutation",
        dangerous=True,
    )

    # ===== 6. 分析工具（合并 analyze_data + check_requirement_quality + analyze_requirement_coverage）=====
    registry.register(
        name="analyze_data",
        description="数据分析（统一入口）。通过 analysis_type 参数选择分析类型：statistics（通用统计，按字段分组计数）、requirement_quality（需求质量评估，含完整性评分和问题列表，可选重复检测）、requirement_coverage（需求覆盖率分析，统计需求与测试用例的覆盖关系）。",
        parameters={
            "type": "object",
            "properties": {
                "analysis_type": {
                    "type": "string",
                    "enum": ["statistics", "requirement_quality", "requirement_coverage"],
                    "description": "分析类型：statistics=通用统计（默认），requirement_quality=需求质量评估，requirement_coverage=需求覆盖率分析"
                },
                "object_type": {
                    "type": "string",
                    "description": "对象类型（analysis_type=statistics 时必填），如 bug、testcase 等"
                },
                "group_by": {
                    "type": "string",
                    "description": "按哪个字段分组统计（analysis_type=statistics 时必填），如 status、priority 等"
                },
                "filters": {
                    "type": "object",
                    "description": "过滤条件",
                    "additionalProperties": True
                },
                "requirement_id": {
                    "type": "string",
                    "description": "需求UUID（analysis_type=requirement_quality 时必填）"
                },
                "include_duplicates": {
                    "type": "boolean",
                    "description": "是否包含重复检测（analysis_type=requirement_quality 时可选，默认 false）"
                },
                "similarity_threshold": {
                    "type": "number",
                    "description": "重复检测相似度阈值（0-1，默认0.7）",
                    "default": 0.7
                },
                "product_id": {
                    "type": "string",
                    "description": "产品UUID（analysis_type=requirement_coverage 时必填）"
                },
                "requirement_ids": {
                    "type": "array",
                    "items": {"type": "string"},
                    "description": "需求UUID列表（analysis_type=requirement_coverage 时可选）"
                }
            },
            "required": []
        },
        handler=_analyze_data,
        category="analysis",
    )

    # ===== 7. 隐含需求挖掘工具 =====
    registry.register(
        name="discover_implicit_requirements",
        description="从显式需求中挖掘隐含需求上下文。返回需求原始数据和辅助上下文提示，辅助AI从边界条件、异常场景、安全性、性能、兼容性5个维度推理隐含需求。",
        parameters={
            "type": "object",
            "properties": {
                "requirement_id": {
                    "type": "string",
                    "description": "需求的UUID"
                }
            },
            "required": ["requirement_id"]
        },
        handler=_discover_implicit_requirements,
        category="analysis",
    )

    # ===== 7.5 需求变更影响分析工具 =====
    registry.register(
        name="analyze_requirement_change_impact",
        description="分析需求变更对测试资产的影响范围。当需求关键字段（名称/描述/验收标准/优先级等）变更时，检索关联的测试设计、测试用例、测试计划，返回受影响对象列表和影响等级评估。",
        parameters={
            "type": "object",
            "properties": {
                "requirement_id": {
                    "type": "string",
                    "description": "需求的UUID"
                },
                "changed_fields": {
                    "type": "array",
                    "items": {"type": "string"},
                    "description": "变更的字段名列表（如 ['name', 'desc', 'criteria']），不提供则分析所有关键字段"
                }
            },
            "required": ["requirement_id"]
        },
        handler=_analyze_requirement_change_impact,
        category="analysis",
    )

    # ===== 7.6 需求重复检测工具 =====
    registry.register(
        name="check_requirement_duplicates",
        description="检查需求之间的重复/相似情况。基于名称相似度(SequenceMatcher)检测同一产品下的重复需求，支持精确匹配和相似度匹配。",
        parameters={
            "type": "object",
            "properties": {
                "product_id": {
                    "type": "string",
                    "description": "产品ID（限定检测范围）"
                },
                "requirement_names": {
                    "type": "array",
                    "items": {"type": "string"},
                    "description": "待检测的需求名称列表"
                },
                "similarity_threshold": {
                    "type": "number",
                    "description": "相似度阈值（0-1，默认0.7）",
                    "default": 0.7
                }
            },
            "required": ["product_id", "requirement_names"]
        },
        handler=_check_requirement_duplicates,
        category="analysis",
    )

    # ===== 8. 缺陷状态流转工具（合并 transition + get_available）=====
    registry.register(
        name="transition_bug_status",
        description="缺陷状态流转（统一入口）。通过 action 参数选择操作：transition（执行状态流转，需提供 target_status）、get_available（查看当前可用的状态转换）。修改缺陷状态时必须使用此工具，禁止使用 update_object 修改 status 字段。",
        parameters={
            "type": "object",
            "properties": {
                "action": {
                    "type": "string",
                    "enum": ["transition", "get_available"],
                    "description": "操作类型：transition=执行状态流转（默认），get_available=查看可用转换"
                },
                "bug_id": {
                    "type": "string",
                    "description": "缺陷的UUID"
                },
                "target_status": {
                    "type": "string",
                    "description": "目标状态（action=transition 时必填），如 activated、resolved、closed、reactivated、pending"
                },
                "remark": {
                    "type": "string",
                    "description": "操作备注（action=transition 时可选）"
                }
            },
            "required": ["bug_id"]
        },
        handler=_transition_bug_status,
        category="workflow",
    )

    # ===== 9. 需求状态流转工具（合并 transition + get_available）=====
    registry.register(
        name="transition_requirement_status",
        description="需求状态流转（统一入口）。通过 action 参数选择操作：transition（执行状态流转，需提供 target_status）、get_available（查看当前可用的状态转换）。修改需求状态时必须使用此工具，禁止使用 update_object 修改 status 字段。",
        parameters={
            "type": "object",
            "properties": {
                "action": {
                    "type": "string",
                    "enum": ["transition", "get_available"],
                    "description": "操作类型：transition=执行状态流转（默认），get_available=查看可用转换"
                },
                "requirement_id": {
                    "type": "string",
                    "description": "需求的UUID"
                },
                "target_status": {
                    "type": "string",
                    "description": "目标状态（action=transition 时必填），如 reviewing、activated、closed、draft"
                },
                "remark": {
                    "type": "string",
                    "description": "操作备注（action=transition 时可选）"
                }
            },
            "required": ["requirement_id"]
        },
        handler=_transition_requirement_status,
        category="workflow",
    )

    # ===== 10. Schema 工具（合并 get_object_schema + get_enum_options）=====
    registry.register(
        name="get_schema",
        description="查询对象字段结构和枚举选项。提供 object_type 获取字段结构；设置 include_enums=true 同时获取枚举选项；仅提供 dict_type 或 object_type+field_name 则只返回枚举选项。在创建不熟悉的对象前，先调用此工具了解字段结构和可用枚举值。",
        parameters={
            "type": "object",
            "properties": {
                "object_type": {
                    "type": "string",
                    "description": "对象类型，如 bug、testcase、requirement 等"
                },
                "include_enums": {
                    "type": "boolean",
                    "description": "是否在字段结构中包含枚举选项，默认 false"
                },
                "dict_type": {
                    "type": "string",
                    "description": "字典类型标识，如 tms_bug_status、tms_tc_type 等"
                },
                "field_name": {
                    "type": "string",
                    "description": "字段名（与 object_type 配合查询枚举，如 status）"
                }
            }
        },
        handler=_get_schema,
        category="query",
    )

    # ===== 11. 测试执行工具（合并 run_test_job + get_job_execution_result）=====
    registry.register(
        name="execute_test_job",
        description="测试执行（统一入口）。通过 action 参数选择操作：run（触发测试执行）、get_result（查询执行结果，返回通过率、失败用例详情等）。",
        parameters={
            "type": "object",
            "properties": {
                "action": {
                    "type": "string",
                    "enum": ["run", "get_result"],
                    "description": "操作类型：run=触发测试执行（默认），get_result=查询执行结果"
                },
                "job_id": {
                    "type": "string",
                    "description": "执行任务的UUID"
                },
                "execution_id": {
                    "type": "string",
                    "description": "执行记录UUID（action=get_result 时可选，默认查询最新一次）"
                }
            },
            "required": ["job_id"]
        },
        handler=_execute_test_job,
        category="workflow",
    )

    # ===== 12. 知识库检索工具 =====
    async def _search_knowledge_base(arguments, user=None):
        """搜索知识库，查找与查询相关的文档内容"""
        from apps.tools.knowledge.services.retrieval_service import retrieval_service

        query = arguments.get("query", "")
        knowledge_base_id = arguments.get("knowledge_base_id")

        if not query:
            return {"error": "请提供搜索查询内容"}

        # 确定搜索的知识库范围
        kb_ids = []
        if knowledge_base_id:
            kb_ids = [knowledge_base_id]
        else:
            # 从 agent_id 关联的知识库中搜索
            agent_id = arguments.get("agent_id", "")
            _agent_cfg_for_kb = None
            if agent_id:
                try:
                    from apps.tools.ai.models import AiAgentConfig
                    _cfg = await sync_to_async(AiAgentConfig.objects.get)(agent_id=agent_id)
                    _agent_cfg_for_kb = _cfg
                except Exception:
                    pass
            from apps.tools.knowledge.models import KnowledgeBaseAgent
            if _agent_cfg_for_kb:
                bindings = await sync_to_async(
                    lambda: list(KnowledgeBaseAgent.objects.filter(
                        agent_config=_agent_cfg_for_kb,
                        search_mode__in=['auto', 'always'],
                    ).values_list('knowledge_base_id', flat=True))
                )()
                kb_ids = [str(kb_id) for kb_id in bindings]
            else:
                kb_ids = []

        if not kb_ids:
            return {"results": [], "message": "未找到关联的知识库，请先配置知识库关联"}

        results = await sync_to_async(retrieval_service.search)(
            query=query,
            knowledge_base_ids=kb_ids,
        )

        return {
            "results": results,
            "total": len(results),
            "query": query,
        }

    registry.register(
        name="search_knowledge_base",
        description="搜索知识库，查找与查询相关的文档内容。当用户的问题可能涉及项目文档、技术规范、业务规则等知识库中的内容时，使用此工具检索相关信息。",
        parameters={
            "type": "object",
            "properties": {
                "query": {
                    "type": "string",
                    "description": "搜索查询内容"
                },
                "knowledge_base_id": {
                    "type": "string",
                    "description": "指定知识库ID（可选，不指定则搜索当前智能体关联的所有知识库）"
                }
            },
            "required": ["query"]
        },
        handler=_search_knowledge_base,
        category="knowledge",
    )

    # ===== 13. 执行结果分析工具 =====
    registry.register(
        name="analyze_execution_result",
        description="分析测试执行结果，自动分类失败根因（环境问题ENV/用例问题CASE/脚本问题SCRIPT/产品缺陷BUG/待定TODO）。返回失败用例的根因分析分布和详情。",
        parameters={
            "type": "object",
            "properties": {
                "job_id": {
                    "type": "string",
                    "description": "执行任务的UUID"
                },
                "execution_id": {
                    "type": "string",
                    "description": "执行记录UUID（可选，默认查询最新一次）"
                }
            },
            "required": ["job_id"]
        },
        handler=_analyze_execution_result,
        category="analysis",
    )

    # ===== 13.5 执行失败自动创建缺陷工具 =====
    registry.register(
        name="auto_create_bug_from_failure",
        description="从测试执行失败自动创建缺陷草稿。当执行结果分析结论为BUG时，自动收集失败信息（用例名/步骤/日志/环境）生成缺陷草稿，草稿需人工确认后激活。",
        parameters={
            "type": "object",
            "properties": {
                "joblog_id": {
                    "type": "string",
                    "description": "执行日志(JobLog)的ID"
                }
            },
            "required": ["joblog_id"]
        },
        handler=_auto_create_bug_from_failure,
        category="mutation",
    )

    # ===== 13.6 缺陷根因分析工具 =====
    registry.register(
        name="analyze_bug_root_cause",
        description="AI驱动的缺陷根因分析。收集缺陷描述、关联用例、执行日志等信息，推断根因类别（代码缺陷/设计缺陷/安全缺陷/性能缺陷/数据问题/环境问题/测试脚本问题），并生成修复建议和类似历史缺陷。",
        parameters={
            "type": "object",
            "properties": {
                "bug_id": {
                    "type": "string",
                    "description": "缺陷的UUID"
                }
            },
            "required": ["bug_id"]
        },
        handler=_analyze_bug_root_cause,
        category="analysis",
    )

    # ===== 13.7 全链路追溯矩阵工具 =====
    registry.register(
        name="trace_matrix",
        description="全链路追溯矩阵。支持正向追溯（需求->设计->用例->执行->缺陷）和反向追溯（缺陷->用例->设计->需求）。通过 source_type 和 source_id 指定起点，direction 控制追溯方向。",
        parameters={
            "type": "object",
            "properties": {
                "source_type": {
                    "type": "string",
                    "enum": ["requirement", "design", "testcase", "bug", "execution"],
                    "description": "追溯起点的对象类型"
                },
                "source_id": {
                    "type": "string",
                    "description": "追溯起点的对象UUID"
                },
                "direction": {
                    "type": "string",
                    "enum": ["forward", "backward"],
                    "description": "追溯方向：forward=正向（源头到末端），backward=反向（末端到源头）",
                    "default": "forward"
                }
            },
            "required": ["source_type", "source_id"]
        },
        handler=_trace_matrix,
        category="analysis",
    )

    # ===== 13.8 脚本执行失败自动修复工具 =====
    registry.register(
        name="auto_fix_script",
        description="脚本执行失败自动修复。收集失败日志+原始脚本+用例步骤，生成修复建议。仅对分析结论为SCRIPT的失败用例有效。",
        parameters={
            "type": "object",
            "properties": {
                "joblog_id": {
                    "type": "string",
                    "description": "执行日志(JobLog)的ID"
                }
            },
            "required": ["joblog_id"]
        },
        handler=_auto_fix_script,
        category="mutation",
    )

    # ===== 13.9 重复缺陷自动检测工具 =====
    registry.register(
        name="check_duplicate_bugs",
        description="检查缺陷是否与已有缺陷重复。支持两种模式：1) 提供 bug_id 检查已有缺陷的重复情况；2) 提供 name（可选 description）检查待创建缺陷是否重复。三级匹配策略：精确匹配 -> 名称相似度匹配 -> 名称+描述混合相似度匹配。",
        parameters={
            "type": "object",
            "properties": {
                "bug_id": {
                    "type": "string",
                    "description": "已有缺陷ID（模式1：检查已有缺陷是否重复）"
                },
                "name": {
                    "type": "string",
                    "description": "缺陷名称（模式2：检查待创建缺陷是否重复）"
                },
                "description": {
                    "type": "string",
                    "description": "缺陷描述（模式2：辅助相似度判断）"
                },
                "product_id": {
                    "type": "string",
                    "description": "产品ID（限定检测范围，提高准确性）"
                },
                "similarity_threshold": {
                    "type": "number",
                    "description": "相似度阈值（0-1，默认0.7）",
                    "default": 0.7
                }
            }
        },
        handler=_check_duplicate_bugs,
        category="analysis",
    )

    # ===== 13.10 智能测试闭环反馈工具 =====
    registry.register(
        name="closed_loop_feedback",
        description="智能测试闭环反馈：缺陷->用例优化、执行->设计改进。通过 action 参数选择操作：bug_closed（缺陷关闭后评估用例改进）、execution_completed（执行完成后更新用例有效性评分）、review_stale_cases（检查长期未执行或持续失败的用例）。",
        parameters={
            "type": "object",
            "properties": {
                "action": {
                    "type": "string",
                    "enum": ["bug_closed", "execution_completed", "review_stale_cases"],
                    "description": "反馈类型：bug_closed=缺陷关闭反馈，execution_completed=执行结果反馈，review_stale_cases=陈旧用例检查"
                },
                "bug_id": {
                    "type": "string",
                    "description": "缺陷ID（action=bug_closed时必填）"
                },
                "job_id": {
                    "type": "string",
                    "description": "执行任务ID（action=execution_completed时必填）"
                },
                "execution_id": {
                    "type": "string",
                    "description": "执行记录ID（action=execution_completed时可选）"
                },
                "product_id": {
                    "type": "string",
                    "description": "产品ID（action=review_stale_cases时必填）"
                }
            },
            "required": ["action"]
        },
        handler=_closed_loop_feedback,
        category="analysis",
    )

    # ===== 13.11 LLM辅助分析工具 =====
    registry.register(
        name="llm_analyze_failure",
        description="对启发式规则无法分类的失败用例进行LLM深度分析。支持两种模式：1) 提供joblog_id分析单个用例；2) 提供job_id批量分析该任务下所有TODO分类的失败用例。分析结果会自动回写到JobLog.analysis字段。",
        parameters={
            "type": "object",
            "properties": {
                "joblog_id": {
                    "type": "string",
                    "description": "执行日志ID（模式1：分析单个用例）"
                },
                "job_id": {
                    "type": "string",
                    "description": "执行任务ID（模式2：批量分析TODO用例）"
                },
                "execution_id": {
                    "type": "string",
                    "description": "执行记录ID（模式2时可选，默认取最新）"
                }
            }
        },
        handler=_llm_analyze_failure,
        category="analysis",
    )

    # ===== 13.12 测试报告自动生成工具 =====
    registry.register(
        name="generate_test_report",
        description="基于执行记录自动生成测试报告。自动收集执行数据，生成包含执行概要、模块覆盖率、缺陷分布、风险项和改进建议的结构化报告内容。",
        parameters={
            "type": "object",
            "properties": {
                "report_id": {
                    "type": "string",
                    "description": "测试报告ID（必填，用于更新已有报告）"
                },
                "job_id": {
                    "type": "string",
                    "description": "执行任务ID（可选，自动关联最近执行记录）"
                },
                "execution_id": {
                    "type": "string",
                    "description": "执行记录ID（可选，指定特定执行记录）"
                }
            },
            "required": ["report_id"]
        },
        handler=_generate_test_report,
        category="mutation",
    )

    # ===== 13.13 用例去重工具 =====
    registry.register(
        name="deduplicate_testcases",
        description="检测产品下的重复测试用例。基于名称相似度(60%权重)和步骤内容相似度(40%权重)检测冗余用例，返回合并建议。",
        parameters={
            "type": "object",
            "properties": {
                "product_id": {
                    "type": "string",
                    "description": "产品ID（必填）"
                },
                "module_id": {
                    "type": "string",
                    "description": "模块ID（可选，限定检测范围）"
                },
                "similarity_threshold": {
                    "type": "number",
                    "description": "综合相似度阈值（0-1，默认0.8）",
                    "default": 0.8
                }
            },
            "required": ["product_id"]
        },
        handler=_deduplicate_testcases,
        category="analysis",
    )

    # ===== 13.14 缺陷趋势预测工具 =====
    registry.register(
        name="predict_defect_trend",
        description="基于历史缺陷数据预测缺陷趋势。分析缺陷收敛趋势、重启率、修复时长等指标，生成预警信息。趋势分类：converging(收敛中)、stable(稳定)、diverging(发散)。",
        parameters={
            "type": "object",
            "properties": {
                "product_id": {
                    "type": "string",
                    "description": "产品ID（必填）"
                },
                "days": {
                    "type": "integer",
                    "description": "分析天数（默认30天）",
                    "default": 30
                }
            },
            "required": ["product_id"]
        },
        handler=_predict_defect_trend,
        category="analysis",
    )

    # ===== 14. 脚本质量检查工具 =====
    def _generate_and_validate_script(arguments, user):
        """生成测试脚本并自动质量检查，合格后回填到用例"""
        testcase_id = arguments["testcase_id"]
        framework_type = arguments.get("framework_type", "pytest")
        threshold = arguments.get("auto_save_threshold", 60)

        # 1. 获取用例数据
        from apps.tms.testcase.models import TestCase
        testcase = TestCase.objects.filter(id=testcase_id).first()
        if not testcase:
            return {"error": f"用例 {testcase_id} 不存在"}

        # 2. 调用质量管道
        from apps.tms.testcase.quality.pipeline import QualityPipeline
        pipeline = QualityPipeline(framework_type)
        testcase_data = {
            "name": testcase.name,
            "steps": testcase.steps or [],
            "precondition": testcase.precondition,
        }
        result = pipeline.run(testcase.script or "", testcase_data)

        # 3. 保存质量报告
        from apps.tms.testcase.models import ScriptQualityReport
        syntax_passed = False
        static_score = 0
        semantic_coverage = 0.0
        for layer in result.get("layers", []):
            if layer.get("layer") == "L1":
                syntax_passed = layer.get("passed", False)
            elif layer.get("layer") == "L2":
                static_score = layer.get("score", 0)
            elif layer.get("layer") == "L3":
                semantic_coverage = layer.get("coverage", 0.0)

        ScriptQualityReport.objects.create(
            testcase=testcase,
            script_source=testcase.script_source,
            overall_score=result.get("overall_score", 0),
            quality_level=result.get("quality_level", "不合格"),
            syntax_passed=syntax_passed,
            static_score=static_score,
            semantic_coverage=semantic_coverage,
            details=result.get("layers", []),
            suggestions=result.get("suggestions", []),
        )

        # 4. 判断是否自动保存
        if result["passed"] and result.get("overall_score", 0) >= threshold:
            return {
                "status": "passed",
                "score": result["overall_score"],
                "quality_level": result["quality_level"],
                "message": f"脚本质量评分 {result['overall_score']}，已自动保存",
            }
        else:
            return {
                "status": "failed",
                "score": result.get("overall_score", 0),
                "quality_level": result.get("quality_level", "不合格"),
                "message": f"脚本质量评分 {result.get('overall_score', 0)}，低于阈值 {threshold}，建议修改",
                "suggestions": result.get("suggestions", []),
            }

    registry.register(
        name="generate_and_validate_script",
        description="生成测试脚本并自动质量检查，合格后回填到用例。一步完成生成→检查→回填。",
        parameters={
            "type": "object",
            "properties": {
                "testcase_id": {
                    "type": "integer",
                    "description": "用例ID",
                },
                "framework_type": {
                    "type": "string",
                    "description": "框架类型: pytest/playwright",
                },
                "auto_save_threshold": {
                    "type": "integer",
                    "description": "自动保存阈值(0-100)，默认60",
                }
            },
            "required": ["testcase_id"]
        },
        handler=_generate_and_validate_script,
        category="composite",
    )
