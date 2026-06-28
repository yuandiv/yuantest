# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from .views import (
    AiChatView, AiConversationViewSet, AiTestConnectionView,
    GenerateScriptView, AiAgentListView, AiTestPlanView,
    AiBugAnalysisView, AiMCPConfigViewSet, AiAgentConfigViewSet,
    AiMCPStatusView, AiMCPPresetView, AiSkillConfigViewSet,
    QualityStandardView, GenerateDesignView, GenerateCasesView,
    EvaluateCasesView, AiModelConfigViewSet,
    AiTraceView, AiCostStatsView,
    AiMemoryView,
)

router = routers.SimpleRouter()
router.register(r'conversations', AiConversationViewSet, basename='ai-conversation')
router.register(r'mcp_configs', AiMCPConfigViewSet, basename='ai-mcp-config')
router.register(r'agent_configs', AiAgentConfigViewSet, basename='ai-agent-config')
router.register(r'skill_configs', AiSkillConfigViewSet, basename='ai-skill-config')
router.register(r'model_configs', AiModelConfigViewSet, basename='ai-model-config')

urlpatterns = [
    path('chat/', AiChatView.as_view(), name='ai-chat'),
    path('test_connection/', AiTestConnectionView.as_view(), name='ai-test-connection'),
    path('generate_script/', GenerateScriptView.as_view(), name='ai-generate-script'),
    path('agents/', AiAgentListView.as_view(), name='ai-agent-list'),
    path('test_plan/', AiTestPlanView.as_view(), name='ai-test-plan'),
    path('bug_analysis/', AiBugAnalysisView.as_view(), name='ai-bug-analysis'),
    path('mcp_status/', AiMCPStatusView.as_view(), name='ai-mcp-status'),
    path('mcp_presets/', AiMCPPresetView.as_view(), name='ai-mcp-presets'),
    path('mcp_configs/import_json/', AiMCPConfigViewSet.as_view({'post': 'import_json'}), name='ai-mcp-import-json'),
    path('quality-standard/', QualityStandardView.as_view(), name='ai-quality-standard'),
    path('generate-design/', GenerateDesignView.as_view(), name='ai-generate-design'),
    path('generate-cases/', GenerateCasesView.as_view(), name='ai-generate-cases'),
    path('evaluate-cases/', EvaluateCasesView.as_view(), name='ai-evaluate-cases'),
    path('traces/', AiTraceView.as_view(), name='ai-traces'),
    path('cost_stats/', AiCostStatsView.as_view(), name='ai-cost-stats'),
    path('memories/', AiMemoryView.as_view(), name='ai-memories'),
]
urlpatterns += router.urls
