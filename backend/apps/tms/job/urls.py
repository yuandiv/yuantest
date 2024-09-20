# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.tms.job.views import *

router = routers.SimpleRouter()
router.register(r"log", JobLogViewSet)
router.register(r"plugin", JobPluginViewSet)
router.register(r"execution", JobExecutionViewSet)
router.register(r"", JobViewSet)

urlpatterns = []
urlpatterns += router.urls
