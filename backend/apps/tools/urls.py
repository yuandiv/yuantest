# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('general/', include('apps.tools.general.urls')),
    path('analysis/', include('apps.tools.analysis.urls')),
]
urlpatterns += router.urls
