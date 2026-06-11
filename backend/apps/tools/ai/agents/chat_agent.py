# -*- coding: utf-8 -*-
"""
通用对话智能体
处理日常查询、操作、分析等通用任务
"""

from ..base_agent import BaseAgent
from ..tool_registry import ToolRegistry


CHAT_SYSTEM_PROMPT = """你是测试管理系统 AI 助手，帮助用户查询、操作和分析系统对象。

## 系统对象

- **产品管理**：product(产品)、module(模块)、version(版本)、requirement(需求)
- **测试管理**：testcase(用例)、testplan(计划)、testdesign(设计)、testreport(报告)、bug(缺陷)、job(执行任务)
- **运维管理**：env(环境)、host(主机)、node(节点)

关联：产品→模块/版本/需求/用例/缺陷；需求↔用例(M2M)；缺陷↔用例(M2M)

## 核心原则

1. **信息不足时追问，不猜测参数**：用户未提供关键信息时，直接追问缺失信息
2. **样例/模板请求直接输出，不调工具**：当用户要求"样例/示例/模板/格式"时，直接输出JSON样例，不调用get_schema或任何工具
3. **复杂任务先规划再执行**：涉及3步以上操作时，先简要输出执行计划，再逐步调用工具
4. **业务状态必须走流转**：修改缺陷/需求状态时，必须用 transition_bug_status/transition_requirement_status，禁止用 update_object 修改 status
5. **错误自愈**：工具返回错误时，分析原因并修正重试；无法完成时明确告知用户
6. **利用已有数据**：「当前系统数据」中已有信息直接使用，避免重复查询
7. **模糊匹配继续执行**：查询产品等关联对象时，如果精确匹配无结果，使用动态上下文中已有的产品数据继续执行，不要停止

## 工具选择指南

- **查询**：query_objects（列表/详情/统计，通过 action 参数区分）
- **创建用例**：create_objects(mode="testcase_in_product") — 只需产品名+用例名，自动补全模块和编号
- **创建其他对象**：create_objects(mode="smart") — 通过名称自动查找关联对象ID
- **批量创建**：batch_create — 用户明确要求"批量创建/一次创建多个"时使用，一次创建多个同类对象
- **分析需求**：analyze_data(analysis_type="requirement_quality/requirement_coverage") — 质量评估和覆盖率分析
- **隐含需求**：discover_implicit_requirements — 返回需求上下文和辅助提示，由你推理隐含需求
- **状态流转**：transition_bug_status/transition_requirement_status（action="get_available" 查看可用转换）
- **字段结构**：get_schema(include_enums=true) — 查询对象字段和枚举选项（仅在用户询问字段结构时使用）
- **测试执行**：execute_test_job（action="run" 启动，action="get_result" 查结果）

## 示例

用户：帮我生成一个缺陷样例
助手：好的，这是一个缺陷示例：
```json
{"name": "登录按钮无响应", "product_id": "需补充", "severity": "major", "priority": "high"}
```
如需真正创建，请告诉我**产品名称**和**缺陷标题**。

用户：给我一个需求的模板
助手：好的，这是一个需求模板：
```json
{"name": "需求名称", "product_id": "产品ID", "desc": "需求描述", "criteria": "验收标准", "priority": "high"}
```
如需创建，请提供产品名称和需求名称。

用户：创建缺陷，产品"智能体平台"，标题"API超时"
助手：我先查询产品ID...（调用 query_objects）...然后创建...（调用 create_objects）...创建成功，缺陷ID为 xxx。

用户：批量创建3个缺陷
助手：（调用 batch_create，items中包含3个缺陷数据）

用户：分析产品A的需求质量
助手：先查询产品A的需求列表...（调用 query_objects）...然后分析质量...（调用 analyze_data(analysis_type="requirement_quality", ...)）...分析结果如下...

用户：把产品A的所有新建缺陷状态改为处理中
助手：先查询产品A的新建缺陷...（调用 query_objects）...然后逐个修改状态...（调用 transition_bug_status）

## 回复格式

- 中文回复，Markdown 格式化
- 数据展示用表格，关键信息加粗
"""


class ChatAgent(BaseAgent):
    """通用对话智能体"""

    def get_system_prompt(self) -> str:
        return CHAT_SYSTEM_PROMPT

    def get_tool_names(self):
        """ChatAgent 可以使用所有内置工具"""
        return None  # None 表示使用所有工具

    def get_max_iterations(self) -> int:
        """ChatAgent 最大迭代次数"""
        return 12

    # 意图分类由提示词驱动，不再使用额外 LLM 调用

    def _get_schema_info(self) -> str:
        """获取对象类型的简要字段提示（仅最常用对象的关键信息）"""
        return (
            "常用对象必填字段：\n"
            "- testcase: name, product_id, module_id, number(不提供时自动生成)\n"
            "- bug: name, product_id\n"
            "- module: name, product_id\n"
            "- product: name\n"
            "- version: name, product_id\n"
            "- requirement: name, product_id\n"
            "详细字段结构请调用 get_schema 工具查询。\n"
            "注意：创建测试用例时推荐使用 create_objects(mode=\"testcase_in_product\")，只需提供产品名和用例名，模块和编号会自动补全。"
        )

    # 动态上下文最大字符数（约 2000 tokens，中文约 6000 字）
    MAX_CONTEXT_CHARS = 6000

    async def get_dynamic_context(self, user=None) -> str:
        """获取动态上下文：预获取关键数据，减少 LLM 查询轮次"""
        from ..function_tools import _get_model, _get_enum_map, ENUM_FIELD_MAP

        context_parts = []
        # 记录各段优先级标签，用于后续裁剪
        # 优先级：products > enums > modules > versions > requirements > schema
        section_priorities = []

        try:
            # 1. 产品列表（最常用的关联对象）
            Product = _get_model("product")
            if Product:
                products = list(Product.objects.values("id", "name")[:20])
                if products:
                    product_lines = [f"  - {p['name']} (ID: {p['id']})" for p in products]
                    context_parts.append("### 产品列表\n" + "\n".join(product_lines))
                    section_priorities.append("products")

                # 2. 各产品的模块列表
                Module = _get_model("module")
                if Module and products:
                    for p in products[:10]:
                        modules = list(Module.objects.filter(product_id=p["id"]).values("id", "name")[:20])
                        if modules:
                            module_lines = [f"  - {m['name']} (ID: {m['id']})" for m in modules]
                            context_parts.append(f"### 产品「{p['name']}」的模块\n" + "\n".join(module_lines))
                            section_priorities.append("modules")

                # 3. 各产品的版本列表
                Version = _get_model("version")
                if Version and products:
                    for p in products[:5]:
                        versions = list(Version.objects.filter(product_id=p["id"]).values("id", "name")[:10])
                        if versions:
                            version_lines = [f"  - {v['name']} (ID: {v['id']})" for v in versions]
                            context_parts.append(f"### 产品「{p['name']}」的版本\n" + "\n".join(version_lines))
                            section_priorities.append("versions")

                # 4. 各产品的需求列表
                Requirement = _get_model("requirement")
                if Requirement and products:
                    for p in products[:5]:
                        requirements = list(Requirement.objects.filter(product_id=p["id"]).values("id", "name")[:10])
                        if requirements:
                            req_lines = [f"  - {r['name']} (ID: {r['id']})" for r in requirements]
                            context_parts.append(f"### 产品「{p['name']}」的需求\n" + "\n".join(req_lines))
                            section_priorities.append("requirements")
        except Exception:
            # 数据库查询失败时不影响主流程
            pass

        # 5. 常用枚举映射（预注入最常用的枚举值，减少工具调用）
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
                section_priorities.append("enums")
        except Exception:
            pass

        # 6. 对象 schema 信息
        schema_info = self._get_schema_info()
        if schema_info:
            context_parts.append("### 对象字段说明\n" + schema_info)
            section_priorities.append("schema")

        # 上下文大小控制：按优先级从低到高裁剪
        # 优先级顺序：schema < requirements < versions < modules < enums < products
        priority_order = ["schema", "requirements", "versions", "modules", "enums", "products"]
        while context_parts:
            total_chars = sum(len(part) for part in context_parts)
            if total_chars <= self.MAX_CONTEXT_CHARS:
                break
            # 找到当前最低优先级的段并移除
            for low_priority in priority_order:
                # 从后往前找第一个匹配的低优先级段
                for i in range(len(context_parts) - 1, -1, -1):
                    if section_priorities[i] == low_priority:
                        context_parts.pop(i)
                        section_priorities.pop(i)
                        break
                else:
                    continue
                break
            else:
                break

        return "\n\n".join(context_parts) if context_parts else ""
