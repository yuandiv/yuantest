# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.tms.jobtemp.views import *

router = routers.SimpleRouter()
router.register(r'', JobTempViewSet)

urlpatterns = [
    path('start', JobTempViewSet.as_view({'put': 'start'})),
]
urlpatterns += router.urls
