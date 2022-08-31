# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.protocol.views import *

router = routers.SimpleRouter()
router.register(r'type', ProtocolViewSet)
router.register(r'field', PFieldViewSet)

urlpatterns = [ 
     path('type/treeselect', ProtocolViewSet.as_view({'get':'treeselect'})),
     path('type/import', ProtocolViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),
     path('type/export', ProtocolViewSet.as_view({'post': 'export_data', })),
     path('field/import', PFieldViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),
     path('field/export', PFieldViewSet.as_view({'post': 'export_data', })),
]
urlpatterns += router.urls
