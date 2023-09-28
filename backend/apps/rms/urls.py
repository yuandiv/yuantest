# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('protocol/', include('apps.rms.protocol.urls')),
    path('packet/', include('apps.rms.packet.urls')),
    path('sample/', include('apps.rms.sample.urls')),
]
urlpatterns += router.urls
