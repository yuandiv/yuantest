# -*- coding: utf-8 -*-


import os
import uuid
import django
from datetime import datetime
from core.initialize import Initialize
from apps.sys.models import Menu, DictType, DictData
from apps.tools.ai.models import AiSkillConfig, AiAgentConfig

os.environ.setdefault("DJANGO_SETTINGS_MODULE", "application.settings")
django.setup()


class Init(Initialize):

    def init_dict(self):
        dict_type = []
        dict_data = []
        self.save(DictType, dict_type, "字典类型")
        self.save(DictData, dict_data, "字典数据")

    def init_menu(self):
        """
        初始化菜单表-工具管理
        """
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

    def init_skills(self):
        """初始化内置 Skill 配置"""
        builtin_skills = [
            {
                "name": "test-case-design",
                "description": "使用等价类划分、边界值分析、正交实验法等专业方法设计高质量测试用例",
                "prompt": "# 测试用例设计技能\n\n你是一位专业的测试用例设计专家。当用户请求设计测试用例时，请遵循以下方法论：\n\n## 设计方法\n1. **等价类划分**：将输入域划分为有效等价类和无效等价类，确保每个等价类至少被一个用例覆盖\n2. **边界值分析**：对边界值及其邻近值（刚好低于、等于、刚好高于边界）设计用例\n3. **正交实验法**：当参数组合较多时，使用正交表减少用例数量同时保证覆盖率\n4. **场景法**：基于业务流程设计场景用例（基本流 + 备选流）\n5. **错误推测法**：基于经验推测可能出错的场景\n\n## 输出格式\n每个测试用例应包含：\n- 用例编号\n- 用例标题（简洁描述测试目的）\n- 前置条件\n- 测试步骤\n- 预期结果\n- 优先级（P0/P1/P2/P3）\n\n## 注意事项\n- 正向用例和反向用例都要覆盖\n- 关注数据类型、长度、格式、范围等约束条件\n- 考虑并发、性能、安全等非功能性场景",
                "order": 10,
                "is_builtin": True,
                "agent_types": ["chat", "test_planner"],
            },
            {
                "name": "bug-analysis",
                "description": "按严重程度、优先级、根因等维度系统分析缺陷",
                "prompt": "# 缺陷分析技能\n\n你是一位专业的缺陷分析专家。当用户请求分析缺陷时，请遵循以下分析框架：\n\n## 分析维度\n1. **严重程度分析**：致命/严重/一般/提示/建议\n2. **优先级评估**：立即修复/高优先/中优先/低优先\n3. **根因分析**：使用5Why法追溯根本原因\n4. **分类统计**：按模块、类型、阶段、原因分类\n5. **趋势分析**：缺陷发现率、修复率、遗留率趋势\n6. **分布分析**：按模块/开发人员/时间段的缺陷分布\n\n## 输出格式\n- 缺陷概览（总数、各严重程度数量）\n- 根因分析（Top5 根因及占比）\n- 模块热力图（缺陷密度最高的模块）\n- 趋势判断（是否收敛、是否需要加强测试）\n- 改进建议（针对根因的具体改进措施）",
                "order": 20,
                "is_builtin": True,
                "agent_types": ["chat", "bug_analyzer"],
            },
            {
                "name": "requirement-review",
                "description": "从完整性、一致性、可测试性等维度评审需求质量",
                "prompt": "# 需求评审技能\n\n你是一位专业的需求评审专家。当用户请求评审需求时，请遵循以下评审框架：\n\n## 评审维度\n1. **完整性**：需求描述是否包含所有必要信息（功能、约束、接口、数据）\n2. **一致性**：需求之间是否存在矛盾或冲突\n3. **可测试性**：需求是否可以被验证（有明确的验收标准）\n4. **可行性**：技术实现是否可行\n5. **清晰性**：表述是否无歧义\n6. **可追踪性**：需求是否可追溯到业务目标\n\n## 输出格式\n- 评审评分（各维度 1-5 分）\n- 问题清单（按严重程度排序）\n- 改进建议（针对每个问题的具体修改建议）\n- 风险评估（未解决需求问题可能带来的风险）",
                "order": 30,
                "is_builtin": True,
                "agent_types": ["chat", "requirement_analyzer"],
            },
            {
                "name": "test-report",
                "description": "按标准模板生成结构化测试报告",
                "prompt": "# 测试报告生成技能\n\n你是一位专业的测试报告撰写专家。当用户请求生成测试报告时，请遵循以下模板：\n\n## 报告结构\n1. **概述**：测试目标、范围、时间、人员\n2. **测试环境**：硬件、软件、网络配置\n3. **测试执行情况**：\n   - 用例执行统计（总数/通过/失败/阻塞/未执行）\n   - 执行率、通过率\n4. **缺陷统计**：\n   - 按严重程度分布\n   - 按模块分布\n   - 修复率、遗留缺陷\n5. **风险评估**：\n   - 质量风险（遗留缺陷影响）\n   - 进度风险（未完成测试项）\n6. **测试结论**：是否达到发布标准\n7. **改进建议**：后续迭代改进方向\n\n## 注意事项\n- 数据要准确，使用工具查询实际数据\n- 结论要客观，基于数据说话\n- 风险评估要具体，不能泛泛而谈",
                "order": 40,
                "is_builtin": True,
                "agent_types": ["chat", "test_planner"],
            },
            {
                "name": "api-test-script",
                "description": "生成 Python/Requests 接口自动化测试脚本",
                "prompt": "# API 测试脚本生成技能\n\n你是一位专业的接口自动化测试工程师。当用户请求生成 API 测试脚本时，请遵循以下规范：\n\n## 技术栈\n- 语言：Python 3.10+\n- HTTP 库：requests\n- 测试框架：pytest\n- 数据驱动：pytest.mark.parametrize\n- 断言：assert + jsonpath\n\n## 脚本规范\n1. **文件命名**：test_{module}_api.py\n2. **类命名**：Test{Module}API\n3. **方法命名**：test_{operation}_{scenario}\n4. **Fixture 使用**：\n   - base_url 通过 conftest.py fixture 提供\n   - 认证 token 通过 fixture 自动注入\n5. **断言规范**：\n   - 状态码断言\n   - 响应结构断言（关键字段存在）\n   - 业务逻辑断言（返回值符合预期）\n6. **异常场景**：\n   - 参数缺失\n   - 参数类型错误\n   - 权限不足\n   - 资源不存在\n\n## 输出格式\n- 完整的 pytest 脚本代码\n- 必要的 conftest.py 配置\n- 运行说明",
                "order": 50,
                "is_builtin": True,
                "agent_types": ["chat", "script_generator"],
            },
        ]
        for skill_data in builtin_skills:
            agent_types = skill_data.pop("agent_types", [])
            skill, created = AiSkillConfig.objects.update_or_create(
                name=skill_data["name"],
                defaults={**skill_data},
            )
            if agent_types:
                agent_configs = list(
                    AiAgentConfig.objects.filter(
                        agent_type__in=agent_types
                    ).values_list("id", flat=True)
                )
                skill.agents.set(agent_configs)
        print(f"    初始化完成[{AiSkillConfig._meta.label} => 内置Skill配置]")

    def run(self):
        self.init_dict()
        self.init_menu()
        self.init_skills()


def main(reset=False):
    Init(reset).run()
    pass


if __name__ == "__main__":
    main()
