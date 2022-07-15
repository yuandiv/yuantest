# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from api.system.role.views import *

router = routers.SimpleRouter()
router.register(r'', RoleViewSet)

urlpatterns = [ 
    path('getMenus/<int:pk>',RoleViewSet.as_view({'get': 'getMenus'})),
    path('getDepts/<int:pk>',RoleViewSet.as_view({'get': 'getDepts'})),
    path('dataScope',RoleViewSet.as_view({'put': 'dataScope'}))
]
urlpatterns += router.urls
