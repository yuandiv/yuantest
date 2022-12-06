# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.tms.testlog.views import *

router = routers.SimpleRouter()
router.register(r'', TestLogViewSet)

urlpatterns = [
    path('export', TestLogViewSet.as_view({'post': 'export_data', })),
    path('record', TestLogViewSet.as_view({'post': 'record', })),
]
urlpatterns += router.urls
