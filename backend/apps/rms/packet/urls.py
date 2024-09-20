# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.rms.packet.views import *

router = routers.SimpleRouter()
router.register(r"type", PacketTypeViewSet)
router.register(r"field", PacketFieldViewSet)

urlpatterns = []
urlpatterns += router.urls
