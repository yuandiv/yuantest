# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.sms.protocol.views import *

router = routers.SimpleRouter()
router.register(r'type', ProtocolTypeViewSet)
router.register(r'field', ProtocolFieldViewSet)
router.register(r'folder', ProtocolFolderViewSet)

urlpatterns = [
    path('protocol/folder/treeselect',
         ProtocolFolderViewSet.as_view({'get': 'treeselect'})),
]
urlpatterns += router.urls
