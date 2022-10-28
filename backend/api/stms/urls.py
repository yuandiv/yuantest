# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('protocol/', include('api.stms.protocol.urls')),
    path('testcase/', include('api.stms.testcase.urls')),
    path('testlog/', include('api.stms.testlog.urls')),
    path('job/', include('api.stms.job.urls')),
    path('joblog/', include('api.stms.joblog.urls')),
]
urlpatterns += router.urls
