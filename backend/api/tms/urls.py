# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('plan/',include('api.tms.plan.urls')),
    path('testcase/',include('api.tms.testcase.urls')),
    path('library/',include('api.tms.library.urls')),
]
urlpatterns += router.urls
