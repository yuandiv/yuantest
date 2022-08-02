# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('protocol/',include('api.ptms.protocol.urls')),
    path('testcase/',include('api.ptms.testcase.urls')),
]
urlpatterns += router.urls
