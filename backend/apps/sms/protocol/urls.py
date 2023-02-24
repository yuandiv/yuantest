# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.sms.protocol.views import *

router = routers.SimpleRouter()
router.register(r'test', ProtocolTestViewSet)
router.register(r'type', ProtocolTypeViewSet)
router.register(r'field', ProtocolFieldViewSet)

urlpatterns = [
    path('type/treeselect',
         ProtocolTypeViewSet.as_view({'get': 'treeselect'})),
]
urlpatterns += router.urls
