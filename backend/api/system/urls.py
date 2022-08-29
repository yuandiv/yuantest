# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('',include('api.system.login.urls')),
    path('',include('api.system.user.urls')),
    path('', include('api.system.router.urls')),
    path('', include('api.system.dict.urls')),
    path('', include('api.system.dept.urls')),
    path('', include('api.system.post.urls')),
    path('',include('api.system.role.urls')),
    path('',include('api.system.menu.urls')),
    path('',include('api.system.config.urls')),
    path('',include('api.system.notice.urls')),
    path('',include('api.system.file_list.urls')),
    path('',include('api.system.whitelist.urls')),
    path('',include('api.system.loginlog.urls')),
    path('',include('api.system.operlog.urls')),
]
urlpatterns += router.urls
