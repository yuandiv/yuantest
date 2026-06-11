# -*- coding: utf-8 -*-
"""
测试设计生成智能体
框架约束+LLM自主：系统定义方法论框架，LLM自主决定如何应用
"""

from ..base_agent import BaseAgent
from ..prompt_builder import build_design_system_prompt


class DesignGeneratorAgent(BaseAgent):
    """测试设计生成智能体（框架约束+LLM自主）"""

    def get_system_prompt(self) -> str:
        return build_design_system_prompt()

    def get_tool_names(self):
        return ["query_objects"]

    async def get_dynamic_context(self, user=None) -> str:
        """预取需求列表，减少LLM查询轮次"""
        from ..function_tools import _get_model

        context_parts = []
        try:
            Requirement = _get_model("requirement")
            if Requirement:
                requirements = list(Requirement.objects.values("id", "name", "desc")[:20])
                if requirements:
                    lines = [f"  - {r['name']} (ID: {r['id']})" for r in requirements]
                    context_parts.append("### 需求列表\n" + "\n".join(lines))
        except Exception:
            pass
        return "\n\n".join(context_parts)
