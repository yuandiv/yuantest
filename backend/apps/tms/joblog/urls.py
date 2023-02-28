# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.tms.joblog.views import *

router = routers.SimpleRouter()
router.register(r'', JobLogViewSet)

urlpatterns = [
    path('record', JobLogViewSet.as_view({'post': 'record', })),
]
urlpatterns += router.urls
