# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.rms.packet.views import *

router = routers.SimpleRouter()
router.register(r'type', PacketTypeViewSet)
router.register(r'field', PacketFieldViewSet)

urlpatterns = [
    path('type/treeselect/', PacketTypeViewSet.as_view({'get': 'treeselect'}))
]
urlpatterns += router.urls
