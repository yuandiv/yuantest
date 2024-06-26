# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.tms.job.views import *

router = routers.SimpleRouter()
router.register(r'log', JobLogViewSet)
router.register(r'plugin', JobPluginViewSet)
router.register(r'execution', JobExecutionViewSet)
router.register(r'', JobViewSet)

urlpatterns = [
    path('plugin/download/', JobPluginViewSet.as_view({'post': 'download'})),
    path('start/', JobViewSet.as_view({'put': 'start'})),
    path('retry/', JobViewSet.as_view({'put': 'retry'})),
    path('stop/', JobViewSet.as_view({'put': 'stop'})),
    path('stop_all/', JobViewSet.as_view({'put': 'stop_all'})),
    path('pause/', JobViewSet.as_view({'put': 'pause'})),
    path('resume/', JobViewSet.as_view({'put': 'resume'})),
]
urlpatterns += router.urls
