# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.tools.analysis.views import *

router = routers.SimpleRouter()
router.register(r"job", AnalysisJobViewSet)
router.register(r"file", AnalysisFileViewSet)
router.register(r"info", AnalysisInfoViewSet)

urlpatterns = []
urlpatterns += router.urls
