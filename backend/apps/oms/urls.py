# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('device/', include('apps.oms.device.urls')),
    path('hawkeye/', include('apps.oms.hawkeye.urls')),
]
urlpatterns += router.urls
