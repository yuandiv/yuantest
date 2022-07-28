# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from api.system.role.views import *

router = routers.SimpleRouter()
router.register(r'', RoleViewSet)

urlpatterns = [ 
    path('<int:pk>/get_menus',RoleViewSet.as_view({'get': 'get_menus'})),
    path('<int:pk>/get_depts',RoleViewSet.as_view({'get': 'get_depts'})),
    path('authRole/allocated',RoleViewSet.as_view({'get': 'allocated'})),
    path('authRole/unallocated',RoleViewSet.as_view({'get': 'unallocated'})),
    path('authRole/cancel',RoleViewSet.as_view({'put': 'cancel'})),
    path('authRole/cancel_all',RoleViewSet.as_view({'put': 'cancel_all'})),
    path('authRole/select_all',RoleViewSet.as_view({'put': 'select_all'})),
]
urlpatterns += router.urls
