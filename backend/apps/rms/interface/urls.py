# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.rms.interface.views import *

router = routers.SimpleRouter()
router.register(r'', InterfaceViewSet)

urlpatterns = [
]
urlpatterns += router.urls
