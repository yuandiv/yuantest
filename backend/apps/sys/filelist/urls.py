# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.sys.filelist.views import FileViewSet

router = routers.SimpleRouter()
router.register(r'file', FileViewSet)
urlpatterns = [
    path('download',FileViewSet.as_view({'post': 'download'})),
    path('treeselect/', FileViewSet.as_view({'get': 'treeselect'})),
]
urlpatterns += router.urls
