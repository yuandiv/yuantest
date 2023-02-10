# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from apps.system.config.views import *

router = routers.SimpleRouter()
router.register(r'config', ConfigViewSet)

urlpatterns = [
]
urlpatterns += router.urls
