# -*- coding: utf-8 -*-
"""
测试用例生成智能体
框架约束+LLM自主：系统定义方法论感知规则和命名规范，LLM自主决定用例内容
"""

from ..base_agent import BaseAgent
from ..prompt_builder import build_case_system_prompt


class CaseGeneratorAgent(BaseAgent):
    """测试用例生成智能体（框架约束+LLM自主）"""

    def get_system_prompt(self) -> str:
        return build_case_system_prompt()

    def get_tool_names(self):
        return ["query_objects", "create_objects"]

    def get_max_iterations(self) -> int:
        """批量创建用例需要更多迭代"""
        return 15

    # Plan-Execute 由提示词驱动，不再强制启用

    async def get_dynamic_context(self, user=None) -> str:
        """预取产品/模块/版本数据，减少LLM查询轮次"""
        from ..function_tools import _get_model

        context_parts = []
        try:
            Product = _get_model("product")
            if Product:
                products = list(Product.objects.values("id", "name")[:20])
                if products:
                    lines = [f"  - {p['name']} (ID: {p['id']})" for p in products]
                    context_parts.append("### 产品列表\n" + "\n".join(lines))

                    Module = _get_model("module")
                    if Module:
                        for p in products[:10]:
                            modules = list(Module.objects.filter(product_id=p["id"]).values("id", "name")[:20])
                            if modules:
                                m_lines = [f"  - {m['name']} (ID: {m['id']})" for m in modules]
                                context_parts.append(f"### 产品「{p['name']}」的模块\n" + "\n".join(m_lines))

                    Version = _get_model("version")
                    if Version:
                        for p in products[:5]:
                            versions = list(Version.objects.filter(product_id=p["id"]).values("id", "name")[:10])
                            if versions:
                                v_lines = [f"  - {v['name']} (ID: {v['id']})" for v in versions]
                                context_parts.append(f"### 产品「{p['name']}」的版本\n" + "\n".join(v_lines))
        except Exception:
            pass
        return "\n\n".join(context_parts)
