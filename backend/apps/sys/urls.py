# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('', include('apps.sys.login.urls')),
    path('', include('apps.sys.user.urls')),
    path('', include('apps.sys.router.urls')),
    path('', include('apps.sys.dict.urls')),
    path('', include('apps.sys.dept.urls')),
    path('', include('apps.sys.post.urls')),
    path('', include('apps.sys.role.urls')),
    path('', include('apps.sys.menu.urls')),
    path('', include('apps.sys.config.urls')),
    path('', include('apps.sys.notice.urls')),
    path('', include('apps.sys.file_list.urls')),
    path('', include('apps.sys.whitelist.urls')),
    path('', include('apps.sys.loginlog.urls')),
    path('', include('apps.sys.operlog.urls')),
]
urlpatterns += router.urls
