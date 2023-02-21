# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.sms.protocol.views import *

router = routers.SimpleRouter()
router.register(r'test', ProtocolTestViewSet)
router.register(r'type', ProtocolTypeViewSet)
router.register(r'field', ProtocolFieldViewSet)

urlpatterns = [
    path('test/import',
         ProtocolFieldViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),
    path('test/export',
         ProtocolFieldViewSet.as_view({'post': 'export_data', })),
    path('type/treeselect',
         ProtocolTypeViewSet.as_view({'get': 'treeselect'})),
    path('type/import',
         ProtocolTypeViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),
    path('type/export',
         ProtocolTypeViewSet.as_view({'post': 'export_data', })),
    path('field/import',
         ProtocolFieldViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),
    path('field/export',
         ProtocolFieldViewSet.as_view({'post': 'export_data', })),
]
urlpatterns += router.urls
