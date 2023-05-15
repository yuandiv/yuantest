# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pts.parsing.views import *

router = routers.SimpleRouter()
router.register(r'', ParsingViewSet)

urlpatterns = [
]
urlpatterns += router.urls
