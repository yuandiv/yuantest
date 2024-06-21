# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from .views import *

router = routers.SimpleRouter()
router.register(r'', NodeViewSet)

urlpatterns = [
]
urlpatterns += router.urls
