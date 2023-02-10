# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.tms.joblog.views import *

router = routers.SimpleRouter()
router.register(r'', JobLogViewSet)

urlpatterns = [
    path('export', JobLogViewSet.as_view({'post': 'export_data', })),
    path('record', JobLogViewSet.as_view({'post': 'record', })),
]
urlpatterns += router.urls
