# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from api.system.config.views import *

router = routers.SimpleRouter()
router.register(r'', ConfigViewSet)

urlpatterns = [
]
urlpatterns += router.urls
