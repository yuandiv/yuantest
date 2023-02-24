# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pms.version.views import *

router = routers.SimpleRouter()
router.register(r'', VersionViewSet)

urlpatterns = [
    path('treeselect/', VersionViewSet.as_view({'get': 'treeselect'})),
]
urlpatterns += router.urls
