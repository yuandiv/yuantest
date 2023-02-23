# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pms.module.views import *

router = routers.SimpleRouter()
router.register(r'', ModuleViewSet)

urlpatterns = [
    path('treeselect', ModuleViewSet.as_view({'get': 'treeselect'})),
    path('import', ModuleViewSet.as_view(
        {'get': 'import_data', 'post': 'import_data'})),
    path('export', ModuleViewSet.as_view({'post': 'export_data', })),
    path('history', ModuleViewSet.as_view({'post': 'history', })),
]
urlpatterns += router.urls
