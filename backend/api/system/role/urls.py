# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from api.system.role.views import *

router = routers.SimpleRouter()
router.register(r'', RoleViewSet)
router.register(r'auth/', RoleAuthUserViewSet)

urlpatterns = [ 
    path('<int:pk>/get_menus',RoleViewSet.as_view({'get': 'get_menus'})),
    path('<int:pk>/get_depts',RoleViewSet.as_view({'get': 'get_depts'})),
    path('allocated_list',RoleViewSet.as_view({'get': 'allocated_list'})),
    path('unallocated_list',RoleAuthUserViewSet.as_view({'get': 'unallocated_list'})),
    path('cancel',RoleAuthUserViewSet.as_view({'put': 'cancel'})),
    path('cancel_all',RoleAuthUserViewSet.as_view({'put': 'cancel_all'})),
    path('select_all',RoleAuthUserViewSet.as_view({'put': 'select_all'})),
]
urlpatterns += router.urls
