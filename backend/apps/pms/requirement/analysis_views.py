# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from .analysis_models import RequirementAnalysis, AnalysisFeedback
from .analysis_serializers import (
    RequirementAnalysisListSerializer,
    RequirementAnalysisDetailSerializer,
    RequirementAnalysisCreateSerializer,
    AnalysisFeedbackSerializer,
    AnalysisFeedbackCreateSerializer,
)


class RequirementAnalysisViewSet(CustomModelViewSet):
    """需求分析记录管理接口"""

    queryset = RequirementAnalysis.objects.all()
    serializer_class = RequirementAnalysisDetailSerializer
    list_serializer_class = RequirementAnalysisListSerializer
    create_serializer_class = RequirementAnalysisCreateSerializer
    update_serializer_class = RequirementAnalysisCreateSerializer


class AnalysisFeedbackViewSet(CustomModelViewSet):
    """分析反馈管理接口"""

    queryset = AnalysisFeedback.objects.all()
    serializer_class = AnalysisFeedbackSerializer
    create_serializer_class = AnalysisFeedbackCreateSerializer
    update_serializer_class = AnalysisFeedbackCreateSerializer
