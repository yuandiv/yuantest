# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('protocol/',include('api.pfms.protocol.urls')),
    path('testcase/',include('api.pfms.testcase.urls')),
    path('testlog/',include('api.pfms.testlog.urls')),
    path('job/',include('api.pfms.job.urls')),
    path('joblog/',include('api.pfms.joblog.urls')),
]
urlpatterns += router.urls
