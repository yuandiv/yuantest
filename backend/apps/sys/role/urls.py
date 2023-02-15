# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from apps.sys.role.views import *

router = routers.SimpleRouter()
router.register(r'role', RoleViewSet)

urlpatterns = [
    path('<str:pk>/get_menus', RoleViewSet.as_view({'get': 'get_menus'})),
    path('<str:pk>/get_depts', RoleViewSet.as_view({'get': 'get_depts'})),
    path('<str:pk>/change_status',
         RoleViewSet.as_view({'put': 'change_status'})),
    path('get_related', RoleViewSet.as_view({'get': 'get_related'})),
    path('get_unrelated', RoleViewSet.as_view(
        {'get': 'get_unrelated'})),
    path('add_unrelated', RoleViewSet.as_view(
        {'put': 'add_unrelated'})),
    path('remove_related', RoleViewSet.as_view(
        {'put': 'remove_related'})),
]
urlpatterns += router.urls
