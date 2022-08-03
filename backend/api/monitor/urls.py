# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('online/',include('api.monitor.online.urls')),
]
urlpatterns += router.urls
