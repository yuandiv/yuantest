# -*- coding: utf-8 -*-

from os import system
from django.urls import path
from rest_framework import routers
from apps.system.router.views import *
from django.contrib.auth import logout

router = routers.SimpleRouter()
router.register(r'router', RouterViewSet)

urlpatterns = [
    path('get_routers/', RouterViewSet.as_view({'get': 'get_routers'})),
]
urlpatterns += router.urls
