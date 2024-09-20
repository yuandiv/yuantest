# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.rms.protocol.views import *

router = routers.SimpleRouter()
router.register(r"type", ProtocolTypeViewSet)
router.register(r"field", ProtocolFieldViewSet)

urlpatterns = []
urlpatterns += router.urls
