# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.sys.user.views import *

router = routers.SimpleRouter()
router.register(r'user', UserViewSet)

urlpatterns = [
    path('user/<str:pk>/change_password/',
         UserViewSet.as_view({'put': 'change_password'})),
    path('user/<str:pk>/change_status/',
         UserViewSet.as_view({'put': 'change_status'})),
    path('user/<str:pk>/reset_password/',
         UserViewSet.as_view({'put': 'reset_password'})),
    path('user/get_info/', UserViewSet.as_view({'get': 'get_info'})),
    path('user/get_profile/', UserViewSet.as_view({'get': 'get_profile'})),
    path('user/update_profile',
         UserViewSet.as_view({'put': 'update_profile'})),
    path('user/get_related/', UserViewSet.as_view({'get': 'get_related'})),
    path('user/get_unrelated/', UserViewSet.as_view(
        {'get': 'get_unrelated'})),
    path('user/add_unrelated', UserViewSet.as_view(
        {'put': 'add_unrelated'})),
    path('user/remove_related/', UserViewSet.as_view(
        {'put': 'remove_related'})),
    path('user/avatar/', UserViewSet.as_view({'put': 'avatar'})),


]
urlpatterns += router.urls
