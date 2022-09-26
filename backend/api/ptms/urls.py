# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('product/',include('api.ptms.product.urls')),
    path('version/',include('api.ptms.version.urls')),
    path('iterate/',include('api.ptms.iterate.urls')),
    path('module/',include('api.ptms.module.urls')),
    path('requirement/',include('api.ptms.requirement.urls')),
    path('plan/',include('api.ptms.plan.urls')),
    path('device/',include('api.ptms.device.urls')),
    path('testcase/',include('api.ptms.testcase.urls')),
    path('testlog/',include('api.ptms.testlog.urls')),
    path('job/',include('api.ptms.job.urls')),
    path('joblog/',include('api.ptms.joblog.urls')),
    path('library/',include('api.ptms.library.urls')),
]
urlpatterns += router.urls
