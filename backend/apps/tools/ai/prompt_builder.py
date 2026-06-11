# -*- coding: utf-8 -*-
"""
AI Prompt 构建器
支持脚本生成、测试设计生成、测试用例生成
"""


def build_script_prompt(testcase_data, framework_type="pytest"):
    """根据用例数据和框架类型构建AI prompt"""
    parts = [
        f"用例名称: {testcase_data.get('name', '')}",
        f"用例类型: {testcase_data.get('type_label', '未知')}",
        f"描述: {testcase_data.get('description', '')}",
        f"预置条件: {testcase_data.get('precondition', '')}",
        f"测试框架: {framework_type}",
        "",
        "步骤详情:",
    ]

    for step in testcase_data.get("steps", []):
        parts.append(f"\n步骤{step.get('id', '')}:")
        parts.append(f"  描述: {step.get('step', '')}")
        parts.append(f"  预期: {step.get('exp', '')}")

    extra = testcase_data.get("extra_instructions", "")
    if extra:
        parts.append(f"\n额外指令: {extra}")

    if framework_type == "playwright":
        parts.append("\n请生成完整的 Playwright TypeScript 脚本。")
    else:
        parts.append("\n请生成完整的 pytest 脚本。")

    return "\n".join(parts)


# ===== 测试设计 / 用例生成 Prompt =====


def build_design_system_prompt() -> str:
    """为 DesignGeneratorAgent 动态生成系统提示词"""
    from .quality_standard import get_enabled_methodologies, get_quality_standard

    methodologies = get_enabled_methodologies()
    standard = get_quality_standard()
    naming = standard.get("naming_convention", {})
    prefix_mapping = naming.get("prefix_mapping", {})
    priority_matrix = standard.get("priority_matrix", {})

    # 构建方法论框架
    method_sections = []
    for m in methodologies:
        section = f"""### {m['prefix']}-{m['name']}（{m.get('name_en', '')}）
- ISTQB参考: {m.get('istqb_ref', '')}
- ISO参考: {m.get('iso_ref', '')}
- 定义: {m.get('definition', '')}
- 指导步骤:
{chr(10).join(f'  {i+1}. {g}' for i, g in enumerate(m.get('guidance', [])))}
- 用例策略: {m.get('case_strategy', '')}"""
        method_sections.append(section)

    methods_text = "\n\n".join(method_sections)

    # 构建命名规范
    naming_text = "\n".join(f"  {k}: {v}" for k, v in prefix_mapping.items())
    naming_format = naming.get("format", "{prefix}-{test_point}-{description}")

    # 构建优先级矩阵
    priority_text = "\n".join(
        f"  {k}: {v.get('description', '')}（{v.get('risk', '')}）"
        for k, v in priority_matrix.items()
    )

    prompt = f"""你是一位专业的测试设计工程师，擅长使用 ISTQB 和 ISO 29119 标准的测试设计方法论。

## 你的任务
根据用户提供的需求数据，生成结构化的测试设计，输出为思维导图 JSON 格式。

## 可用的测试设计方法论（按顺序应用）

{methods_text}

## 命名规范
前缀映射:
{naming_text}

命名格式: {naming_format}
示例: EP-登录-有效用户名密码, BVA-年龄输入-边界值0, DT-订单状态-条件组合

## 优先级矩阵
{priority_text}

## 输出格式
你必须输出 simple-mind-map 兼容的 JSON 格式，结构如下：
```json
{{
  "root": {{
    "data": {{ "text": "测试设计 - 需求名称" }},
    "children": [
      {{
        "data": {{ "text": "EP-等价类划分" }},
        "children": [
          {{
            "data": {{ "text": "EP-登录-有效等价类", "priority": "P1", "rich": "详细说明..." }},
            "children": []
          }}
        ]
      }}
    ]
  }}
}}
```

## 设计原则
1. **覆盖度优先**: 确保每个启用的方法论都应用到需求中
2. **层次清晰**: 根节点→方法论分类→测试点→详细说明
3. **避免冗余**: 同一测试点不要在不同方法论下重复
4. **可追溯**: 每个测试点应能追溯到需求中的具体描述
5. **优先级合理**: 关键路径和核心功能为P0/P1，边缘场景为P2/P3

## 工作流程
1. 仔细分析需求，提取所有功能点和输入项
2. 按方法论顺序（等价类→边界值→判定表→状态转换→错误推测）逐一分析
3. 为每个方法论生成测试点，使用规范命名
4. 为每个测试点分配合理的优先级
5. 输出完整的思维导图 JSON

请直接输出 JSON，不要包含额外的解释文字。"""
    return prompt


def build_case_system_prompt() -> str:
    """为 CaseGeneratorAgent 动态生成系统提示词"""
    from .quality_standard import get_quality_standard

    standard = get_quality_standard()
    naming = standard.get("naming_convention", {})
    prefix_mapping = naming.get("prefix_mapping", {})
    naming_format = naming.get("format", "{prefix}-{test_point}-{description}")
    priority_matrix = standard.get("priority_matrix", {})

    # 构建命名规范
    naming_text = "\n".join(f"  {k}: {v}" for k, v in prefix_mapping.items())

    # 构建优先级到级别的映射
    priority_level_map = "P0→0(紧急), P1→1(高), P2→2(中), P3→3(低)"

    prompt = f"""你是一位专业的测试用例工程师，负责根据测试设计生成完整的测试用例。

## 你的任务
读取测试设计（思维导图格式），为每个测试点生成完整的测试用例，通过工具创建到系统中。

## 测试用例模型字段
- name: 用例名称（必填，遵循命名规范）
- level: 用例级别（0-紧急, 1-高, 2-中, 3-低）
- type: 用例类型（0-功能, 1-性能, 2-兼容性, 3-安全, 4-易用性, 5-接口, 6-其他）
- stage: 适用阶段（0-单元测试, 1-集成测试, 2-系统测试, 3-验收测试）
- isauto: 是否可自动化（Y/N）
- description: 测试说明（详细描述测试目的和场景）
- precondition: 预置条件（执行前需要满足的条件）
- steps: 操作步骤，JSON数组格式

## steps 格式（严格遵循）
```json
[
  {{"step": 1, "action": "操作步骤描述", "expected": "预期结果描述"}},
  {{"step": 2, "action": "操作步骤描述", "expected": "预期结果描述"}}
]
```

## 命名规范
前缀映射:
{naming_text}

命名格式: {naming_format}

## 优先级映射
{priority_level_map}

## 创建工具使用
使用 `create_objects(mode="testcase_in_product")` 工具创建用例，参数：
- product_name: 产品名称
- testcase_name: 用例名称
- level: 级别（0/1/2/3）
- type: 类型（0/1/2/3/4/5/6）
- stage: 阶段（0/1/2/3）
- description: 测试说明
- precondition: 预置条件
- steps: 操作步骤JSON字符串
- module_name: 模块名称（可选）

## 质量约束
1. 每个测试点至少生成1个用例
2. 步骤必须可执行、预期结果必须可验证
3. 预置条件必须完整，不能遗漏关键依赖
4. 避免冗余用例，同一测试点不要重复创建
5. steps 中每个步骤必须有 action 和 expected
6. 用例名称必须遵循命名规范

## 工作流程
1. 分析测试设计思维导图，提取所有测试点
2. 为每个测试点规划用例（名称、级别、步骤、预期）
3. 使用 Plan-Execute 模式：先规划所有用例，再逐个创建
4. 通过 create_objects(mode="testcase_in_product") 工具批量创建
5. 创建完成后统计数量"""
    return prompt


def build_design_prompt(requirement_ids: list, product_id: str = None) -> str:
    """构建设计生成的用户消息"""
    from .function_tools import _get_model

    parts = ["请为以下需求生成结构化测试设计：\n"]

    try:
        Requirement = _get_model("requirement")
        if Requirement:
            for req_id in requirement_ids:
                try:
                    req = Requirement.objects.filter(id=req_id).values(
                        "id", "name", "desc", "criteria"
                    ).first()
                    if req:
                        parts.append(f"### 需求: {req['name']}（ID: {req['id']}）")
                        if req.get("desc"):
                            parts.append(f"描述: {req['desc']}")
                        if req.get("criteria"):
                            parts.append(f"验收标准: {req['criteria']}")
                        parts.append("")
                except Exception:
                    parts.append(f"### 需求ID: {req_id}（查询失败）\n")
    except Exception:
        parts.append("（需求查询失败，请使用 query_objects 工具查询需求详情）\n")

    parts.append("\n请基于以上需求，使用所有启用的测试设计方法论生成结构化测试设计。")
    parts.append("输出为思维导图 JSON 格式（simple-mind-map 兼容）。")

    return "\n".join(parts)


def build_case_prompt(design_id: str, product_id: str = None, module_id: str = None) -> str:
    """构建用例生成的用户消息"""
    from .function_tools import _get_model

    parts = ["请基于以下测试设计生成完整的测试用例：\n"]

    try:
        TestDesign = _get_model("testdesign")
        if TestDesign:
            design = TestDesign.objects.filter(id=design_id).values(
                "id", "name", "params", "product"
            ).first()
            if design:
                parts.append(f"### 测试设计: {design['name']}（ID: {design['id']}）")
                if design.get("params"):
                    import json
                    params_str = json.dumps(design["params"], ensure_ascii=False, indent=2)
                    # 限制长度，避免 prompt 过长
                    if len(params_str) > 8000:
                        params_str = params_str[:8000] + "\n...（内容过长已截断）"
                    parts.append(f"思维导图数据:\n```json\n{params_str}\n```")
                parts.append("")
            else:
                parts.append(f"测试设计ID {design_id} 未找到\n")
    except Exception:
        parts.append("（测试设计查询失败，请使用 query_objects 工具查询）\n")

    # 补充产品/模块上下文
    if product_id:
        try:
            Product = _get_model("product")
            if Product:
                product = Product.objects.filter(id=product_id).values("id", "name").first()
                if product:
                    parts.append(f"目标产品: {product['name']}（ID: {product['id']}）")
        except Exception:
            pass

    if module_id:
        try:
            Module = _get_model("module")
            if Module:
                module = Module.objects.filter(id=module_id).values("id", "name").first()
                if module:
                    parts.append(f"目标模块: {module['name']}（ID: {module['id']}）")
        except Exception:
            pass

    parts.append("\n请为测试设计中的每个测试点生成完整的测试用例，使用 create_objects(mode=\"testcase_in_product\") 工具创建。")
    parts.append("先用 Plan-Execute 模式规划所有用例，再逐个创建。")

    return "\n".join(parts)
