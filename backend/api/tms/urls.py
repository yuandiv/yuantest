# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('bug/', include('api.tms.bug.urls')),
    path('plan/', include('api.tms.plan.urls')),
    path('testcase/', include('api.tms.testcase.urls')),
    path('jobtemp/', include('api.tms.jobtemp.urls')),
    path('job/', include('api.tms.job.urls')),
    path('jobexecution/', include('api.tms.jobexecution.urls')),
    path('joblog/', include('api.tms.joblog.urls')),
]
urlpatterns += router.urls
