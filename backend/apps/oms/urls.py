# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('env/', include('apps.oms.env.urls')),
    path('host/', include('apps.oms.host.urls')),
    path('executor/', include('apps.oms.executor.urls')),
    path('hawkeye/', include('apps.oms.hawkeye.urls')),
]
urlpatterns += router.urls
