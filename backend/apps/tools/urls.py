# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('switch/', include('apps.tools.switch.urls')),
]
urlpatterns += router.urls
