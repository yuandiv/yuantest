# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.sms.protocol.views import *

router = routers.SimpleRouter()
router.register(r'', ProtocolViewSet)

urlpatterns = [
    path('treeselect',
         ProtocolViewSet.as_view({'get': 'treeselect'})),
]
urlpatterns += router.urls
