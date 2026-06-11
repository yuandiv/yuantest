# -*- coding: utf-8 -*-
"""
Skill 管理器
构建 Skill 自动路由提示词，管理 Skill 与智能体的关联
"""

import logging
from typing import List, Optional

logger = logging.getLogger(__name__)


class SkillManager:
    """Skill 管理器"""

    @staticmethod
    def build_auto_routing_prompt(agent_type: str) -> str:
        """构建 Skill 自动路由提示词，注入到系统提示词中"""
        from .models import AiSkillConfig

        skills = AiSkillConfig.objects.filter(
            enabled=True,
            agents__agent_type=agent_type,
        ).order_by("order", "id")

        if not skills.exists():
            return ""

        skill_list = "\n".join([
            f"- {s.name}: {s.description}"
            for s in skills
        ])

        return f"""## 可用技能 (Skills)
在回复用户之前，请先检查以下可用技能列表。如果某个技能明显适用于用户的请求，请在回复中遵循该技能的指令。

可用技能列表：
{skill_list}

如果用户明确指定了要使用的技能，请优先使用该技能。
如果没有技能明显适用，则正常回复，不要强行使用技能。"""

    @staticmethod
    def build_selected_skills_prompt(skill_ids: List[int]) -> str:
        """根据用户手动选择的 Skill ID 构建提示词"""
        from .models import AiSkillConfig

        if not skill_ids:
            return ""

        skills = AiSkillConfig.objects.filter(
            id__in=skill_ids,
            enabled=True,
        ).order_by("order", "id")

        if not skills.exists():
            return ""

        parts = []
        for s in skills:
            parts.append(f"### 技能: {s.name}\n{s.prompt}")

        return f"""## 用户选择的技能
用户选择了以下技能，请在回复中优先使用这些技能的指令：

{chr(10).join(parts)}"""

    @staticmethod
    def get_skill_prompt(skill_name: str) -> Optional[str]:
        """根据名称获取 Skill 的完整 prompt"""
        from .models import AiSkillConfig

        try:
            skill = AiSkillConfig.objects.get(name=skill_name, enabled=True)
            return skill.prompt
        except AiSkillConfig.DoesNotExist:
            return None

    @staticmethod
    def get_active_skills_for_agent(agent_type: str) -> List[dict]:
        """获取指定智能体的所有活跃 Skill"""
        from .models import AiSkillConfig

        skills = AiSkillConfig.objects.filter(
            enabled=True,
            agents__agent_type=agent_type,
        ).order_by("order", "id")
        return [
            {
                "id": s.id,
                "name": s.name,
                "description": s.description,
                "prompt": s.prompt,
            }
            for s in skills
        ]
