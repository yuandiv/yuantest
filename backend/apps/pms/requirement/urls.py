# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pms.requirement.views import *
from apps.pms.requirement.analysis_views import RequirementAnalysisViewSet, AnalysisFeedbackViewSet

router = routers.SimpleRouter()
router.register(r"", RequirementViewSet)
router.register(r"analysis", RequirementAnalysisViewSet, basename="requirement-analysis")
router.register(r"analysis_feedback", AnalysisFeedbackViewSet, basename="analysis-feedback")

urlpatterns = [
    path("operate/", RequirementOperateViewSet.as_view({"get": "list", "post": "create"})),
    path("operate/<str:pk>/", RequirementOperateViewSet.as_view({"get": "retrieve", "put": "update", "patch": "partial_update", "delete": "destroy"})),
]
urlpatterns += router.urls
