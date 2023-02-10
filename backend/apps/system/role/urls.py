# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from apps.system.role.views import *

router = routers.SimpleRouter()
router.register(r'role', RoleViewSet)
router.register(r'role/authRole', AuthRoleViewSet)

urlpatterns = [
    path('<int:pk>/get_menus', RoleViewSet.as_view({'get': 'get_menus'})),
    path('<int:pk>/get_depts', RoleViewSet.as_view({'get': 'get_depts'})),
    path('allocated', AuthRoleViewSet.as_view({'get': 'allocated'})),
    path('unallocated', AuthRoleViewSet.as_view({'get': 'unallocated'})),
    path('cancel', AuthRoleViewSet.as_view({'put': 'cancel'})),
    path('cancel_all', AuthRoleViewSet.as_view({'put': 'cancel_all'})),
    path('select_all', AuthRoleViewSet.as_view({'put': 'select_all'})),
]
urlpatterns += router.urls
