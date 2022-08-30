# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('protocol/',include('api.ptms.protocol.urls')),
    path('testcase/',include('api.ptms.testcase.urls')),
    path('testlog/',include('api.ptms.testlog.urls')),
    path('job/',include('api.ptms.job.urls')),
    path('joblog/',include('api.ptms.joblog.urls')),
]
urlpatterns += router.urls
