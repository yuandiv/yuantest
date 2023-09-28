# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.rms.sample.views import *

router = routers.SimpleRouter()
router.register(r'', SampleViewSet)

urlpatterns = [
    path('files', SampleViewSet.as_view({'get': 'files'}))
]
urlpatterns += router.urls
