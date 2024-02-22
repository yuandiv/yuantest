# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.tools.analysis.views import *

router = routers.SimpleRouter()
router.register(r'job', AnalysisJobViewSet)
router.register(r'file', AnalysisFileViewSet)
router.register(r'info', AnalysisInfoViewSet)

urlpatterns = [
    path('job/start', AnalysisJobViewSet.as_view({'put': 'start'})),
    path('job/stop/', AnalysisJobViewSet.as_view({'put': 'stop'})),
    path('file/download/', AnalysisFileViewSet.as_view({'post': 'download'})),
]
urlpatterns += router.urls
