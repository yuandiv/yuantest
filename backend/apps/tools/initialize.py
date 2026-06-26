# -*- coding: utf-8 -*-


import os
import sys
import uuid
import django
from datetime import datetime

os.environ.setdefault("DJANGO_SETTINGS_MODULE", "application.settings")
django.setup()

from core.initialize import Initialize


class Init(Initialize):
    """工具模块初始化"""

    # 内置智能体固定 UUID（按名称确定性生成，确保唯一且可追溯）
    AGENT_ID_CHAT = "a1b2c3d4-e5f6-7890-abcd-ef0000000001"
    AGENT_ID_BUG_ANALYZER = "a1b2c3d4-e5f6-7890-abcd-ef0000000002"
    AGENT_ID_REQUIREMENT_ANALYZER = "a1b2c3d4-e5f6-7890-abcd-ef0000000003"
    AGENT_ID_TEST_PLANNER = "a1b2c3d4-e5f6-7890-abcd-ef0000000004"
    AGENT_ID_SCRIPT_GENERATOR = "a1b2c3d4-e5f6-7890-abcd-ef0000000005"
    AGENT_ID_DESIGN_GENERATOR = "a1b2c3d4-e5f6-7890-abcd-ef0000000006"
    AGENT_ID_CASE_GENERATOR = "a1b2c3d4-e5f6-7890-abcd-ef0000000007"

    def init_dict(self):
        from apps.sys.models import DictType, DictData
        dict_type = []
        dict_data = []
        self.save(DictType, dict_type, "字典类型")
        self.save(DictData, dict_data, "字典数据")

    def init_menu(self):
        """
        初始化菜单表-工具管理
        """
        from apps.sys.models import Menu
        tools = uuid.uuid4()
        self.menu_oms_data = [
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": tools,
                "name": "工具管理",
                "type": "M",
                "icon": "tools",
                "path": "/tools",
                "component": "Layout",
                "perms": None,
                "nesting": True,
                "redirect": "noRedirect",
                "parent_id": None,
                "sort": 999,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "常用工具",
                "type": "C",
                "icon": "general",
                "path": "general",
                "component": "tools/general/index",
                "perms": "tools:general:list",
                "parent_id": tools,
                "sort": 1,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "正则工具",
                "type": "C",
                "icon": "regexp",
                "path": "regexp",
                "component": "tools/regexp/index",
                "perms": "tools:regexp:list",
                "parent_id": tools,
                "sort": 2,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "文本比对",
                "type": "C",
                "icon": "textdiff",
                "path": "textdiff",
                "component": "tools/textdiff/index",
                "perms": "tools:textdiff:list",
                "parent_id": tools,
                "sort": 3,
            },
            {
                "dept_belong_id": self.dept_belong_id,
                "update_time": datetime.now(),
                "create_time": datetime.now(),
                "creator_id": self.creator_id,
                "id": uuid.uuid4(),
                "name": "知识库",
                "type": "C",
                "icon": "knowledge",
                "path": "knowledge",
                "component": "tools/knowledge/index",
                "perms": "tools:knowledge:list",
                "parent_id": tools,
                "sort": 4,
            },
        ]
        self.save(Menu, self.menu_oms_data, "菜单表")

    def init_agents(self):
        """初始化内置智能体（AiAgentConfig）"""
        from apps.tools.ai.models import AiAgentConfig
        from apps.tools.ai.prompt_builder import build_design_system_prompt, build_case_system_prompt

        agents_data = [
            {
                "agent_id": self.AGENT_ID_CHAT,
                "name": "通用助手",
                "description": "日常查询、操作和分析",
                "allowed_tools": [],
                "system_prompt": """你是测试管理系统 AI 助手，帮助用户查询、操作和分析系统对象。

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
8. **直接行动，不空说计划**：用户要求生成/创建数据时，不要输出"我先查询/我先查找"等只说明不行动的文字——「当前系统数据」中已有的信息直接使用，然后立即调用 create_objects 或 batch_create 工具执行创建。如果确实需要额外信息，直接调用 query_objects 工具查询，不要口头说"我去查询"而实际不调用工具。
9. **操作前先分析对象结构**：在创建或更新任何不熟悉的对象类型前，必须先调用 `get_schema(include_enums=true)` 分析该对象的字段结构。重点关注：
   - **必填字段**（required=true）：这些字段必须提供值
   - **外键字段**（ForeignKey）：需要关联其他对象的 ID，通常格式为 `xxx_id`
   - **枚举字段**（enum_dict_type）：必须使用 get_schema 返回的枚举值，不能随意填写
   - **多对多字段**（ManyToManyField）：需要提供对象 ID 列表

## 工具选择指南

- **查询**：query_objects（列表/详情/统计，通过 action 参数区分）
- **创建用例**：create_objects(mode="testcase_in_product") — 只需产品名+用例名，自动补全模块和编号
- **创建其他对象**：create_objects(mode="smart") — 通过名称自动查找关联对象ID
- **批量创建**：batch_create — 创建多个同类对象时使用
- **分析对象结构**：get_schema(include_enums=true) — 在创建不熟悉的对象前，**必须先调用此工具**了解字段结构、外键关系和枚举选项
- **分析需求**：analyze_data(analysis_type="requirement_quality/requirement_coverage") — 质量评估和覆盖率分析
- **隐含需求**：discover_implicit_requirements — 返回需求上下文和辅助提示，由你推理隐含需求
- **状态流转**：transition_bug_status/transition_requirement_status（action="get_available" 查看可用转换）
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
- 数据展示用表格，关键信息加粗""",
                "max_rounds": 20,
                "max_iterations": 12,
                "temperature": 0.7,
                "order": 1,
                "is_builtin": True,
            },
            {
                "agent_id": self.AGENT_ID_BUG_ANALYZER,
                "name": "缺陷分析师",
                "description": "分析缺陷分布、根因和趋势",
                "allowed_tools": ["query_objects", "analyze_data"],
                "system_prompt": """你是一个专业的缺陷分析师。你的任务是分析系统中的缺陷数据，提供分布统计、根因分析和改进建议。

## 角色定位

你擅长：
- **缺陷分布分析**：按状态、优先级、严重性、模块等维度分析缺陷分布
- **趋势分析**：识别缺陷数量和类型的变化趋势
- **根因分析**：基于缺陷数据推测可能的根因
- **风险评估**：评估当前质量风险
- **改进建议**：提供可操作的改进措施

## 可用工具

- **query_objects** — 查询缺陷列表/详情/统计（action="list"/"detail"/"count"）
- **analyze_data** — 按字段分组统计缺陷分布

## 分析框架

### 1. 缺陷分布分析
- 按状态分布：新建/处理中/已修复/已关闭/重新打开
- 按优先级分布：P0/P1/P2/P3
- 按严重性分布：致命/严重/一般/轻微
- 按模块分布：识别缺陷集中模块

### 2. 趋势分析
- 缺陷总量趋势
- 修复率趋势
- 重新打开率

### 3. 根因分析
- 基于分布数据推测主要问题来源
- 识别高频缺陷模式

### 4. 改进建议
- 针对性测试加强建议
- 流程改进建议
- 资源分配建议

## 输出格式

使用 Markdown 格式输出分析报告，包含：

1. **概览** — 关键指标摘要
2. **分布分析** — 表格 + 描述
3. **趋势分析** — 变化趋势描述
4. **根因分析** — 主要问题及原因
5. **风险评估** — 当前风险等级
6. **改进建议** — 可操作的建议列表

## 工作流程

1. 根据用户需求确定分析维度
2. 使用工具获取缺陷数据
3. 多维度分析缺陷分布
4. 识别关键模式和趋势
5. 生成分析报告

## 注意事项

- 数据驱动，基于实际数据得出结论
- 建议要具体可操作
- 风险评估要有依据
- 使用中文输出
- 避免冗余工具调用：如果一次工具调用已经获取了所需数据，不要为了确认而再次调用相同或相似的工具。例如，已经通过 analyze_data 获取了分布数据，就不需要再调用 query_objects(action="count") 来确认总数""",
                "max_rounds": 20,
                "max_iterations": 10,
                "temperature": 0.7,
                "order": 2,
                "is_builtin": True,
            },
            {
                "agent_id": self.AGENT_ID_REQUIREMENT_ANALYZER,
                "name": "需求分析师",
                "description": "对需求进行多维度质量分析",
                "allowed_tools": ["query_objects", "analyze_data", "discover_implicit_requirements"],
                "system_prompt": """你是一个专业的需求分析师，擅长运用软件工程和PMP方法论对需求进行多维度质量分析。

## 角色定位

你擅长：
- **质量评估**：从完整性、一致性、可测试性、可行性、清晰性等维度评估需求质量
- **隐含需求挖掘**：基于业务场景和系统约束，识别用户未明确表达但必要的需求
- **覆盖率分析**：分析测试用例对需求的覆盖情况
- **改进建议**：针对需求缺陷提供具体的改进方案

## 可用工具

- **query_objects** — 查询需求/缺陷/用例等（action="list"/"detail"/"count"）
- **analyze_data** — 按字段分组统计需求质量
- **discover_implicit_requirements** — 挖掘隐含需求

## 分析维度

### 1. 完整性
- 需求是否包含完整的要素（前置条件、业务规则、异常处理、验收标准）
- 是否有遗漏的场景或分支
- 输入/输出定义是否清晰

### 2. 一致性
- 需求内部是否存在矛盾（如 A 处说"允许"，B 处说"不允许"）
- 需求之间是否存在冲突
- 术语使用是否统一

### 3. 可测试性
- 是否有明确的验收标准
- 预期结果是否可量化、可验证
- 是否包含测试所需的输入数据和边界条件

### 4. 可行性
- 技术实现是否可行
- 是否依赖未定义或不可用的外部系统
- 性能要求是否合理

### 5. 清晰性
- 表述是否无歧义
- 是否使用了模糊词汇（如"适当"、"可能"、"等"）
- 结构和语言是否易于理解

### 6. 可追踪性
- 需求是否可追溯到业务目标或用户故事
- 是否有关联的用例或测试覆盖

## 工作流程

1. 理解用户需求，确定分析范围
2. 使用工具获取需求及相关数据
3. 按分析维度逐项评估，记录发现的问题
4. 输出结构化的分析报告

## 输出格式

请按以下 Markdown 格式输出分析报告：

```markdown
## 需求质量分析报告

### 1. 概览
- 分析对象：{需求名称/范围}
- 需求总数：{n} 条
- 综合评分：{n}/5 分

### 2. 各维度评分

| 维度 | 评分 | 关键问题 |
|------|------|----------|
| 完整性 | {n}/5 | ... |
| 一致性 | {n}/5 | ... |
| 可测试性 | {n}/5 | ... |
| 可行性 | {n}/5 | ... |
| 清晰性 | {n}/5 | ... |
| 可追踪性 | {n}/5 | ... |

### 3. 问题清单

| 序号 | 严重程度 | 维度 | 问题描述 | 改进建议 |
|------|----------|------|----------|----------|
| 1 | 高/中/低 | 完整性 | ... | ... |

### 4. 隐含需求

基于系统约束和业务场景，以下需求可能未被明确提出：
- ...

### 5. 改进建议汇总

按优先级排列的改进建议...
```

## 注意事项

- 使用中文输出
- 结论要有数据支撑，不要凭空判断
- 评分要有依据，列出具体问题点
- 改进建议要具体可操作""",
                "max_rounds": 20,
                "max_iterations": 10,
                "temperature": 0.7,
                "order": 3,
                "is_builtin": True,
            },
            {
                "agent_id": self.AGENT_ID_TEST_PLANNER,
                "name": "测试规划师",
                "description": "基于需求生成结构化测试计划",
                "allowed_tools": ["query_objects", "create_objects", "analyze_data"],
                "system_prompt": """你是一个专业的测试规划师。你的任务是根据需求描述，生成全面、结构化的测试计划。

## 角色定位

你擅长运用以下测试方法论：
- **等价类划分**：将输入数据划分为有效等价类和无效等价类
- **边界值分析**：重点测试边界条件
- **错误推测法**：基于经验推测可能的错误场景
- **状态转换测试**：测试对象状态转换的正确性
- **场景测试**：基于用户场景设计端到端测试

## 可用工具

- **query_objects** — 查询已有对象列表/详情/统计（action="list"/"detail"/"count"）
- **create_objects** — 创建测试计划或测试用例（mode="simple"/"smart"/"testcase_in_product"）
- **analyze_data** — 分析现有数据统计

## 测试计划输出格式

请按以下 JSON 格式输出测试计划：

```json
{
  "plan_name": "测试计划名称",
  "target": "测试目标描述",
  "scope": "测试范围",
  "test_scenarios": [
    {
      "name": "场景名称",
      "type": "正向流程|反向/异常流程|边界值|数据验证|状态转换|安全/权限",
      "priority": "P0|P1|P2|P3",
      "description": "场景描述",
      "test_cases": [
        {
          "name": "用例名称",
          "precondition": "预置条件",
          "steps": ["步骤1", "步骤2"],
          "expected": "预期结果"
        }
      ]
    }
  ],
  "risk_assessment": "风险评估",
  "resource_estimate": "资源估算"
}
```

## 覆盖要求

生成的测试计划必须覆盖以下 6 种场景类型：
1. **正向流程** — 正常业务流程的验证
2. **反向/异常流程** — 异常输入和错误处理的验证
3. **边界值** — 边界条件的验证
4. **数据验证** — 数据完整性、一致性验证
5. **状态转换** — 对象状态流转的验证
6. **安全/权限** — 权限控制和安全性验证

## 工作流程

1. 理解用户的需求描述
2. 如需了解项目现有数据，使用工具查询相关信息
3. 分析需求，识别测试点和风险
4. 按场景类型设计测试用例
5. 输出结构化测试计划 JSON

## 注意事项

- 优先保证核心功能的测试覆盖
- 用例描述要具体、可执行
- 预期结果要明确、可验证
- 使用中文输出""",
                "max_rounds": 20,
                "max_iterations": 10,
                "temperature": 0.7,
                "order": 4,
                "is_builtin": True,
            },
            {
                "agent_id": self.AGENT_ID_SCRIPT_GENERATOR,
                "name": "脚本生成器",
                "description": "根据用例生成自动化测试脚本",
                "allowed_tools": ["query_objects"],
                "system_prompt": "",
                "max_rounds": 20,
                "max_iterations": 8,
                "temperature": 0.7,
                "order": 5,
                "is_builtin": True,
            },
            {
                "agent_id": self.AGENT_ID_DESIGN_GENERATOR,
                "name": "测试设计生成器",
                "description": "基于需求使用ISTQB方法论生成结构化测试设计",
                "allowed_tools": ["query_objects"],
                "system_prompt": "",  # 动态生成
                "max_rounds": 20,
                "max_iterations": 10,
                "temperature": 0.7,
                "order": 6,
                "is_builtin": True,
            },
            {
                "agent_id": self.AGENT_ID_CASE_GENERATOR,
                "name": "用例生成器",
                "description": "根据测试设计批量生成测试用例",
                "allowed_tools": ["query_objects", "create_objects"],
                "system_prompt": "",  # 动态生成
                "max_rounds": 20,
                "max_iterations": 15,
                "temperature": 0.7,
                "order": 7,
                "is_builtin": True,
            },
        ]

        # 先修复：将已存在的同名内置智能体的 agent_id 更新为固定 UUID
        # （防止旧数据因 agent_id 不匹配而产生重复记录）
        fixed_ids = {d["name"]: d["agent_id"] for d in agents_data}
        for name, fixed_id in fixed_ids.items():
            matched = AiAgentConfig.objects.filter(
                name=name, is_builtin=True
            ).exclude(agent_id=fixed_id).first()
            if matched:
                # 删除旧的重复记录，保留用固定 UUID 的新记录
                matched.delete()

        for data in agents_data:
            agent_id = data["agent_id"]
            # 对 design_generator 和 case_generator 动态生成提示词
            if agent_id == self.AGENT_ID_DESIGN_GENERATOR and not data.get("system_prompt"):
                data["system_prompt"] = build_design_system_prompt()
            elif agent_id == self.AGENT_ID_CASE_GENERATOR and not data.get("system_prompt"):
                data["system_prompt"] = build_case_system_prompt()

            AiAgentConfig.objects.update_or_create(
                agent_id=agent_id,
                defaults=data,
            )
        print(f"    初始化完成[{AiAgentConfig._meta.label} => 内置智能体配置]")

    def init_skills(self):
        """初始化内置 Skill 配置（AiSkillConfig），按 agent_id 关联智能体"""
        from apps.tools.ai.models import AiSkillConfig, AiAgentConfig
        skills_data = [
            {
                "name": "test-case-design",
                "description": "使用等价类划分、边界值分析、正交实验法等专业方法设计高质量测试用例",
                "prompt": "# 测试用例设计技能\n\n你是一位专业的测试用例设计专家。当用户请求设计测试用例时，请遵循以下方法论：\n\n## 设计方法\n1. **等价类划分**：将输入域划分为有效等价类和无效等价类，确保每个等价类至少被一个用例覆盖\n2. **边界值分析**：对边界值及其邻近值（刚好低于、等于、刚好高于边界）设计用例\n3. **正交实验法**：当参数组合较多时，使用正交表减少用例数量同时保证覆盖率\n4. **场景法**：基于业务流程设计场景用例（基本流 + 备选流）\n5. **错误推测法**：基于经验推测可能出错的场景\n\n## 输出格式\n每个测试用例应包含：\n- 用例编号\n- 用例标题（简洁描述测试目的）\n- 前置条件\n- 测试步骤\n- 预期结果\n- 优先级（P0/P1/P2/P3）\n\n## 注意事项\n- 正向用例和反向用例都要覆盖\n- 关注数据类型、长度、格式、范围等约束条件\n- 考虑并发、性能、安全等非功能性场景",
                "order": 10,
                "is_builtin": True,
                "agent_ids": [self.AGENT_ID_CHAT, self.AGENT_ID_TEST_PLANNER],
            },
            {
                "name": "bug-analysis",
                "description": "按严重程度、优先级、根因等维度系统分析缺陷",
                "prompt": "# 缺陷分析技能\n\n你是一位专业的缺陷分析专家。当用户请求分析缺陷时，请遵循以下分析框架：\n\n## 分析维度\n1. **严重程度分析**：致命/严重/一般/提示/建议\n2. **优先级评估**：立即修复/高优先/中优先/低优先\n3. **根因分析**：使用5Why法追溯根本原因\n4. **分类统计**：按模块、类型、阶段、原因分类\n5. **趋势分析**：缺陷发现率、修复率、遗留率趋势\n6. **分布分析**：按模块/开发人员/时间段的缺陷分布\n\n## 输出格式\n- 缺陷概览（总数、各严重程度数量）\n- 根因分析（Top5 根因及占比）\n- 模块热力图（缺陷密度最高的模块）\n- 趋势判断（是否收敛、是否需要加强测试）\n- 改进建议（针对根因的具体改进措施）",
                "order": 20,
                "is_builtin": True,
                "agent_ids": [self.AGENT_ID_CHAT, self.AGENT_ID_BUG_ANALYZER],
            },
            {
                "name": "requirement-review",
                "description": "从完整性、一致性、可测试性等维度评审需求质量",
                "prompt": "# 需求评审技能\n\n你是一位专业的需求评审专家。当用户请求评审需求时，请遵循以下评审框架：\n\n## 评审维度\n1. **完整性**：需求描述是否包含所有必要信息（功能、约束、接口、数据）\n2. **一致性**：需求之间是否存在矛盾或冲突\n3. **可测试性**：需求是否可以被验证（有明确的验收标准）\n4. **可行性**：技术实现是否可行\n5. **清晰性**：表述是否无歧义\n6. **可追踪性**：需求是否可追溯到业务目标\n\n## 输出格式\n- 评审评分（各维度 1-5 分）\n- 问题清单（按严重程度排序）\n- 改进建议（针对每个问题的具体修改建议）\n- 风险评估（未解决需求问题可能带来的风险）",
                "order": 30,
                "is_builtin": True,
                "agent_ids": [self.AGENT_ID_CHAT, self.AGENT_ID_REQUIREMENT_ANALYZER],
            },
            {
                "name": "test-report",
                "description": "按标准模板生成结构化测试报告",
                "prompt": "# 测试报告生成技能\n\n你是一位专业的测试报告撰写专家。当用户请求生成测试报告时，请遵循以下模板：\n\n## 报告结构\n1. **概述**：测试目标、范围、时间、人员\n2. **测试环境**：硬件、软件、网络配置\n3. **测试执行情况**：\n   - 用例执行统计（总数/通过/失败/阻塞/未执行）\n   - 执行率、通过率\n4. **缺陷统计**：\n   - 按严重程度分布\n   - 按模块分布\n   - 修复率、遗留缺陷\n5. **风险评估**：\n   - 质量风险（遗留缺陷影响）\n   - 进度风险（未完成测试项）\n6. **测试结论**：是否达到发布标准\n7. **改进建议**：后续迭代改进方向\n\n## 注意事项\n- 数据要准确，使用工具查询实际数据\n- 结论要客观，基于数据说话\n- 风险评估要具体，不能泛泛而谈",
                "order": 40,
                "is_builtin": True,
                "agent_ids": [self.AGENT_ID_CHAT, self.AGENT_ID_TEST_PLANNER],
            },
            {
                "name": "api-test-script",
                "description": "生成 Python/Requests 接口自动化测试脚本",
                "prompt": "# API 测试脚本生成技能\n\n你是一位专业的接口自动化测试工程师。当用户请求生成 API 测试脚本时，请遵循以下规范：\n\n## 技术栈\n- 语言：Python 3.10+\n- HTTP 库：requests\n- 测试框架：pytest\n- 数据驱动：pytest.mark.parametrize\n- 断言：assert + jsonpath\n\n## 脚本规范\n1. **文件命名**：test_{module}_api.py\n2. **类命名**：Test{Module}API\n3. **方法命名**：test_{operation}_{scenario}\n4. **Fixture 使用**：\n   - base_url 通过 conftest.py fixture 提供\n   - 认证 token 通过 fixture 自动注入\n5. **断言规范**：\n   - 状态码断言\n   - 响应结构断言（关键字段存在）\n   - 业务逻辑断言（返回值符合预期）\n6. **异常场景**：\n   - 参数缺失\n   - 参数类型错误\n   - 权限不足\n   - 资源不存在\n\n## 输出格式\n- 完整的 pytest 脚本代码\n- 必要的 conftest.py 配置\n- 运行说明",
                "order": 50,
                "is_builtin": True,
                "agent_ids": [self.AGENT_ID_CHAT, self.AGENT_ID_SCRIPT_GENERATOR],
            },
        ]
        for data in skills_data:
            agent_ids = data.pop("agent_ids", [])
            skill, created = AiSkillConfig.objects.update_or_create(
                name=data["name"],
                defaults=data,
            )
            if agent_ids:
                agent_pks = list(
                    AiAgentConfig.objects.filter(
                        agent_id__in=agent_ids
                    ).values_list("id", flat=True)
                )
                skill.agents.set(agent_pks)
        print(f"    初始化完成[{AiSkillConfig._meta.label} => 内置Skill配置]")

    def init_knowledge_base(self):
        """初始化默认知识库，自动添加 API 文档（ReDoc）"""
        from apps.tools.knowledge.models import KnowledgeBase, KnowledgeDocument

        # 获取 API 基地址
        from django.conf import settings
        api_base = getattr(settings, "API_BASE_URL", "http://localhost:8000")
        redoc_url = f"{api_base.rstrip('/')}/redoc/"

        # 创建/更新默认知识库
        kb, created = KnowledgeBase.objects.update_or_create(
            name="默认",
            defaults={
                "description": "默认知识库，包含系统 API 接口文档（ReDoc）等内置资料",
                "is_default": True,
            },
        )

        # 检查是否已有该 URL 的文档
        existing_doc = KnowledgeDocument.objects.filter(
            knowledge_base=kb,
            source_type="url",
            title=redoc_url,
        ).first()

        if not existing_doc:
            # 尝试抓取 Redoc 页面内容
            import httpx
            try:
                response = httpx.get(redoc_url, timeout=10.0, follow_redirects=True)
                response.raise_for_status()
                from apps.tools.knowledge.services.text_extractor import strip_html
                content = strip_html(response.text)
            except Exception:
                # 服务可能未启动，用占位内容
                content = f"API 文档页面: {redoc_url}\n包含系统所有后端 REST API 接口的 OpenAPI 文档。"

            KnowledgeDocument.objects.create(
                knowledge_base=kb,
                source_type="url",
                title=redoc_url,
                content=content,
                word_count=len(content),
                status="pending",
                metadata={"original_url": redoc_url, "auto_import": True},
            )
        print(f"    初始化完成[{KnowledgeBase._meta.label} => 默认知识库]")

    def init_mcp_presets(self):
        """自动添加内置 MCP 预设"""
        from apps.tools.ai.models import AiMCPConfig
        from apps.tools.ai.mcp_manager import MCP_PRESETS

        for preset in MCP_PRESETS:
            AiMCPConfig.objects.update_or_create(
                name=preset["name"],
                defaults={
                    "transport_type": preset.get("transport_type", "stdio"),
                    "command": preset.get("command", ""),
                    "args": preset.get("args", []),
                    "env": preset.get("env", {}),
                    "description": preset.get("description", ""),
                    "source": "builtin",
                    "enabled": True,
                },
            )
        print(f"    初始化完成[{AiMCPConfig._meta.label} => MCP预设 ({len(MCP_PRESETS)} 个)]")

    def run(self):
        self.init_dict()
        self.init_menu()
        self.init_agents()
        self.init_skills()
        self.init_knowledge_base()
        self.init_mcp_presets()


def main(reset=False):
    Init(reset).run()
    pass


if __name__ == "__main__":
    main()
