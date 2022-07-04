# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.system.menu.views import *

router = routers.SimpleRouter()
router.register(r'menu', MenuViewSet)

urlpatterns = [ 
    path('menu/web_router', MenuViewSet.as_view({'get': 'web_router'})),
]
urlpatterns += router.urls
