# -*- coding: utf-8 -*-

from os import system
from django.urls import path
from rest_framework import routers
from api.system.router.views import *
from django.contrib.auth import logout

router = routers.SimpleRouter()
router.register('', RouterViewSet)

urlpatterns = [ 
        path('getRouters/', RouterViewSet.as_view({'get': 'getRouters'})),
]
urlpatterns += router.urls
