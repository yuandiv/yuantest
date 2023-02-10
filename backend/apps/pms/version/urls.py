# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pms.version.views import *

router = routers.SimpleRouter()
router.register(r'', VersionViewSet)

urlpatterns = [
    path('treeselect/', VersionViewSet.as_view({'get': 'treeselect'})),
    path('import', VersionViewSet.as_view(
        {'get': 'import_data', 'post': 'import_data'})),
    path('export', VersionViewSet.as_view({'post': 'export_data', })),
]
urlpatterns += router.urls
