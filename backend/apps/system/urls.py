# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('', include('apps.system.login.urls')),
    path('', include('apps.system.user.urls')),
    path('', include('apps.system.router.urls')),
    path('', include('apps.system.dict.urls')),
    path('', include('apps.system.dept.urls')),
    path('', include('apps.system.post.urls')),
    path('', include('apps.system.role.urls')),
    path('', include('apps.system.menu.urls')),
    path('', include('apps.system.config.urls')),
    path('', include('apps.system.notice.urls')),
    path('', include('apps.system.file_list.urls')),
    path('', include('apps.system.whitelist.urls')),
    path('', include('apps.system.loginlog.urls')),
    path('', include('apps.system.operlog.urls')),
]
urlpatterns += router.urls
