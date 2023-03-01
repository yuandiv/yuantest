# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.sys.user.views import *

router = routers.SimpleRouter()
router.register(r'user', UserViewSet)

urlpatterns = [
    path('<str:pk>/change_password',
         UserViewSet.as_view({'put': 'change_password'})),
    path('<str:pk>/change_status',
         UserViewSet.as_view({'put': 'change_status'})),
    path('<str:pk>/reset_password',
         UserViewSet.as_view({'put': 'reset_password'})),
    path('get_info', UserViewSet.as_view({'get': 'get_info'})),
    path('get_profile', UserViewSet.as_view({'get': 'get_profile'})),
    path('update_profile', UserViewSet.as_view({'put': 'update_profile'})),
    path('get_related', UserViewSet.as_view({'get': 'get_related'})),
    path('get_unrelated', UserViewSet.as_view(
        {'get': 'get_unrelated'})),
    path('add_unrelated', UserViewSet.as_view(
        {'put': 'add_unrelated'})),
    path('remove_related', UserViewSet.as_view(
        {'put': 'remove_related'})),
    path('avatar', UserViewSet.as_view({'put': 'avatar'})),


]
urlpatterns += router.urls
