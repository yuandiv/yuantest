# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('protocol/', include('apps.sms.protocol.urls')),
    path('packet/', include('apps.sms.packet.urls')),
    path('parsing/', include('apps.sms.parsing.urls')),
    path('filtering/', include('apps.sms.filtering.urls')),
    path('linking/', include('apps.sms.linking.urls')),
    path('postfix/', include('apps.sms.postfix.urls')),
]
urlpatterns += router.urls
