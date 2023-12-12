# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.sys.filelist.views import FileViewSet

router = routers.SimpleRouter()
router.register(r'file', FileViewSet)
urlpatterns = [
    path('file/download/', FileViewSet.as_view({'post': 'download'})),
]
urlpatterns += router.urls
