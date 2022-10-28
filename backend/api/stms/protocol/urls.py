# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.stms.protocol.views import *

router = routers.SimpleRouter()
router.register(r'type', ProtocolViewSet)
router.register(r'field', ProtocolFieldViewSet)

urlpatterns = [
    path('type/treeselect', ProtocolViewSet.as_view({'get': 'treeselect'})),
    path('type/import',
         ProtocolViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),
    path('type/export', ProtocolViewSet.as_view({'post': 'export_data', })),
    path('field/import',
         ProtocolFieldViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),
    path('field/export',
         ProtocolFieldViewSet.as_view({'post': 'export_data', })),
]
urlpatterns += router.urls
