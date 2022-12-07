# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('bug/', include('api.tms.bug.urls')),
    path('plan/', include('api.tms.plan.urls')),
    path('testcase/', include('api.tms.testcase.urls')),
    path('job/', include('api.tms.job.urls')),
    path('jobtemp/', include('api.tms.jobtemp.urls')),
    path('testlog/', include('api.tms.testlog.urls')),
]
urlpatterns += router.urls
