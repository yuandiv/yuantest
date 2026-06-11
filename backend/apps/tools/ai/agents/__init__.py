# -*- coding: utf-8 -*-
"""
智能体模块
"""

from .chat_agent import ChatAgent
from .test_planner_agent import TestPlannerAgent
from .script_generator_agent import ScriptGeneratorAgent
from .bug_analyzer_agent import BugAnalyzerAgent
from .requirement_analyzer_agent import RequirementAnalyzerAgent
from .design_generator_agent import DesignGeneratorAgent
from .case_generator_agent import CaseGeneratorAgent

AGENT_REGISTRY = {
    "chat": ChatAgent,
    "test_planner": TestPlannerAgent,
    "script_generator": ScriptGeneratorAgent,
    "bug_analyzer": BugAnalyzerAgent,
    "requirement_analyzer": RequirementAnalyzerAgent,
    "design_generator": DesignGeneratorAgent,
    "case_generator": CaseGeneratorAgent,
}

__all__ = [
    "ChatAgent",
    "TestPlannerAgent",
    "ScriptGeneratorAgent",
    "BugAnalyzerAgent",
    "RequirementAnalyzerAgent",
    "DesignGeneratorAgent",
    "CaseGeneratorAgent",
    "AGENT_REGISTRY",
]
