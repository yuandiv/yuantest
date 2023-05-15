# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pts.postfix.views import *

router = routers.SimpleRouter()
router.register(r'', PostfixViewSet)

urlpatterns = [
]
urlpatterns += router.urls
