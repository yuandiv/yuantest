# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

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
    path('notice/',include('api.system.notice.urls')),
    path('file/',include('api.system.file_list.urls')),
    path('white_list/',include('api.system.white_list.urls')),
    path('login_log/',include('api.system.login_log.urls')),
]
urlpatterns += router.urls
