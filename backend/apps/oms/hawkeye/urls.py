# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.oms.hawkeye.views import *

router = routers.SimpleRouter()
router.register(r"job/plugin", HawkeyeJobPluginViewSet)
router.register(r"job", HawkeyeJobViewSet)
router.register(r"", HawkeyeViewSet)

urlpatterns = []
urlpatterns += router.urls
