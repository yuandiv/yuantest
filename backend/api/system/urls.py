# -*- coding: utf-8 -*-

from os import system
from django.urls import path, include, re_path
from rest_framework import routers
from django.contrib.auth import logout

router = routers.SimpleRouter()
# router.register(r'menu', MenuViewSet)
# router.register(r'button', ButtonViewSet)
# router.register(r'menu_button', MenuButtonViewSet)
# router.register(r'user', UserViewSet)
# router.register(r'operation_log', OperationLogViewSet)
# router.register(r'area', AreaViewSet)
# router.register(r'file', FileViewSet)
# router.register(r'white_list', WhiteListViewSet)
# router.register(r'config', ConfigViewSet)

urlpatterns = [
    path('',include('api.system.login.urls')),
    path('user/',include('api.system.user.urls')),
    path('router/', include('api.system.router.urls')),
    path('dict/', include('api.system.dict.urls')),
    path('dept/', include('api.system.dept.urls')),
    path('post/', include('api.system.post.urls')),
    path('role/',include('api.system.role.urls')),
    path('menu/',include('api.system.menu.urls')),
    path('config/',include('api.system.config.urls')),
    path('white_list/',include('api.system.white_list.urls')),
    path('login_log/',include('api.system.login_log.urls')),
]
urlpatterns += router.urls
