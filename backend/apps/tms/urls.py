# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('testplan/', include('apps.tms.testplan.urls')),
    path('testcase/', include('apps.tms.testcase.urls')),
    path('job/', include('apps.tms.job.urls')),
    path('jobexecution/', include('apps.tms.jobexecution.urls')),
    path('joblog/', include('apps.tms.joblog.urls')),
    path('bug/', include('apps.tms.bug.urls')),
]
urlpatterns += router.urls
