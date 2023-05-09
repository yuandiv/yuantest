# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('protocol/', include('apps.sms.protocol.urls')),
    path('parsing/', include('apps.sms.parsing.urls')),
]
urlpatterns += router.urls
