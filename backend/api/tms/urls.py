# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('bug/',include('api.tms.bug.urls')),
    path('plan/',include('api.tms.plan.urls')),
    path('testcase/',include('api.tms.testcase.urls')),
]
urlpatterns += router.urls
