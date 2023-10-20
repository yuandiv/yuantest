# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.rms.sample.views import *

router = routers.SimpleRouter()
router.register(r'data', SampleDataViewSet)
router.register(r'file', SampleFileViewSet)

urlpatterns = [
    path('download',SampleFileViewSet.as_view({'post': 'download'})),
]
urlpatterns += router.urls
