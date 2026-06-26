# -*- coding: utf-8 -*-
"""
初始化内置 Skill 配置
运行: python manage.py init_skills
"""

from django.core.management.base import BaseCommand
from apps.tools.ai.models import AiSkillConfig, AiAgentConfig


BUILTIN_SKILLS = [
    {
        "name": "test-case-design",
        "description": "使用等价类划分、边界值分析、正交实验法等专业方法设计高质量测试用例",
        "prompt": """# 测试用例设计技能

你是一位专业的测试用例设计专家。当用户请求设计测试用例时，请遵循以下方法论：

## 设计方法
1. **等价类划分**：将输入域划分为有效等价类和无效等价类，确保每个等价类至少被一个用例覆盖
2. **边界值分析**：对边界值及其邻近值（刚好低于、等于、刚好高于边界）设计用例
3. **正交实验法**：当参数组合较多时，使用正交表减少用例数量同时保证覆盖率
4. **场景法**：基于业务流程设计场景用例（基本流 + 备选流）
5. **错误推测法**：基于经验推测可能出错的场景

## 输出格式
每个测试用例应包含：
- 用例编号
- 用例标题（简洁描述测试目的）
- 前置条件
- 测试步骤
- 预期结果
- 优先级（P0/P1/P2/P3）

## 注意事项
- 正向用例和反向用例都要覆盖
- 关注数据类型、长度、格式、范围等约束条件
- 考虑并发、性能、安全等非功能性场景""",
        "order": 10,
        "agent_ids": ["a1b2c3d4-e5f6-7890-abcd-ef0000000001", "a1b2c3d4-e5f6-7890-abcd-ef0000000004"],
    },
    {
        "name": "bug-analysis",
        "description": "按严重程度、优先级、根因等维度系统分析缺陷",
        "prompt": """# 缺陷分析技能

你是一位专业的缺陷分析专家。当用户请求分析缺陷时，请遵循以下分析框架：

## 分析维度
1. **严重程度分析**：致命/严重/一般/提示/建议
2. **优先级评估**：立即修复/高优先/中优先/低优先
3. **根因分析**：使用5Why法追溯根本原因
4. **分类统计**：按模块、类型、阶段、原因分类
5. **趋势分析**：缺陷发现率、修复率、遗留率趋势
6. **分布分析**：按模块/开发人员/时间段的缺陷分布

## 输出格式
- 缺陷概览（总数、各严重程度数量）
- 根因分析（Top5 根因及占比）
- 模块热力图（缺陷密度最高的模块）
- 趋势判断（是否收敛、是否需要加强测试）
- 改进建议（针对根因的具体改进措施）""",
        "order": 20,
        "agent_ids": ["a1b2c3d4-e5f6-7890-abcd-ef0000000001", "a1b2c3d4-e5f6-7890-abcd-ef0000000002"],
    },
    {
        "name": "requirement-review",
        "description": "从完整性、一致性、可测试性等维度评审需求质量",
        "prompt": """# 需求评审技能

你是一位专业的需求评审专家。当用户请求评审需求时，请遵循以下评审框架：

## 评审维度
1. **完整性**：需求描述是否包含所有必要信息（功能、约束、接口、数据）
2. **一致性**：需求之间是否存在矛盾或冲突
3. **可测试性**：需求是否可以被验证（有明确的验收标准）
4. **可行性**：技术实现是否可行
5. **清晰性**：表述是否无歧义
6. **可追踪性**：需求是否可追溯到业务目标

## 输出格式
- 评审评分（各维度 1-5 分）
- 问题清单（按严重程度排序）
- 改进建议（针对每个问题的具体修改建议）
- 风险评估（未解决需求问题可能带来的风险）""",
        "order": 30,
        "agent_ids": ["a1b2c3d4-e5f6-7890-abcd-ef0000000001", "a1b2c3d4-e5f6-7890-abcd-ef0000000003"],
    },
    {
        "name": "test-report",
        "description": "按标准模板生成结构化测试报告",
        "prompt": """# 测试报告生成技能

你是一位专业的测试报告撰写专家。当用户请求生成测试报告时，请遵循以下模板：

## 报告结构
1. **概述**：测试目标、范围、时间、人员
2. **测试环境**：硬件、软件、网络配置
3. **测试执行情况**：
   - 用例执行统计（总数/通过/失败/阻塞/未执行）
   - 执行率、通过率
4. **缺陷统计**：
   - 按严重程度分布
   - 按模块分布
   - 修复率、遗留缺陷
5. **风险评估**：
   - 质量风险（遗留缺陷影响）
   - 进度风险（未完成测试项）
6. **测试结论**：是否达到发布标准
7. **改进建议**：后续迭代改进方向

## 注意事项
- 数据要准确，使用工具查询实际数据
- 结论要客观，基于数据说话
- 风险评估要具体，不能泛泛而谈""",
        "order": 40,
        "agent_ids": ["a1b2c3d4-e5f6-7890-abcd-ef0000000001", "a1b2c3d4-e5f6-7890-abcd-ef0000000004"],
    },
    {
        "name": "api-test-script",
        "description": "生成 Python/Requests 接口自动化测试脚本",
        "prompt": """# API 测试脚本生成技能

你是一位专业的接口自动化测试工程师。当用户请求生成 API 测试脚本时，请遵循以下规范：

## 技术栈
- 语言：Python 3.10+
- HTTP 库：requests
- 测试框架：pytest
- 数据驱动：pytest.mark.parametrize
- 断言：assert + jsonpath

## 脚本规范
1. **文件命名**：test_{module}_api.py
2. **类命名**：Test{Module}API
3. **方法命名**：test_{operation}_{scenario}
4. **Fixture 使用**：
   - base_url 通过 conftest.py fixture 提供
   - 认证 token 通过 fixture 自动注入
5. **断言规范**：
   - 状态码断言
   - 响应结构断言（关键字段存在）
   - 业务逻辑断言（返回值符合预期）
6. **异常场景**：
   - 参数缺失
   - 参数类型错误
   - 权限不足
   - 资源不存在

## 输出格式
- 完整的 pytest 脚本代码
- 必要的 conftest.py 配置
- 运行说明""",
        "order": 50,
        "agent_ids": ["a1b2c3d4-e5f6-7890-abcd-ef0000000001", "a1b2c3d4-e5f6-7890-abcd-ef0000000005"],
    },
]


class Command(BaseCommand):
    help = "初始化内置 Skill 配置"

    def handle(self, *args, **options):
        created_count = 0
        updated_count = 0

        for skill_data in BUILTIN_SKILLS:
            agent_ids = skill_data.pop("agent_ids", [])
            skill, created = AiSkillConfig.objects.update_or_create(
                name=skill_data["name"],
                defaults={
                    **skill_data,
                    "is_builtin": True,
                },
            )

            if created:
                created_count += 1
            else:
                updated_count += 1

            # 关联智能体
            if agent_ids:
                agent_configs = AiAgentConfig.objects.filter(agent_id__in=agent_ids)
                skill.agents.set(agent_configs)

        self.stdout.write(
            self.style.SUCCESS(
                f"Skill 初始化完成: 新增 {created_count} 个, 更新 {updated_count} 个"
            )
        )
