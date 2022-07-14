# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from api.system.role.views import *

router = routers.SimpleRouter()
router.register(r'', RoleViewSet)

urlpatterns = [ 
    path('get_menus/<int:pk>',RoleViewSet.as_view({'get': 'get_menus'})),
    path('get_depts/<int:pk>',RoleViewSet.as_view({'get': 'get_depts'})),
]
urlpatterns += router.urls
