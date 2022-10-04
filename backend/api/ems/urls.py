# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('testlog/',include('api.ems.testlog.urls')),
    path('job/',include('api.ems.job.urls')),
    path('joblog/',include('api.ems.joblog.urls')),
]
urlpatterns += router.urls
