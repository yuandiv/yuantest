# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from api.system.role.views import *

router = routers.SimpleRouter()
router.register(r'', RoleViewSet)

urlpatterns = [ 
    path('<int:pk>/get_menus',RoleViewSet.as_view({'get': 'get_menus'})),
    path('<int:pk>/get_depts',RoleViewSet.as_view({'get': 'get_depts'})),
    path('authUser/allocated',RoleViewSet.as_view({'get': 'allocated'})),
    path('authUser/unallocated',RoleViewSet.as_view({'get': 'unallocated'})),
    path('authUser/cancel',RoleViewSet.as_view({'put': 'cancel'})),
    path('authUser/cancel_all',RoleViewSet.as_view({'put': 'cancel_all'})),
    path('authUser/select_all',RoleViewSet.as_view({'put': 'select_all'})),
]
urlpatterns += router.urls
