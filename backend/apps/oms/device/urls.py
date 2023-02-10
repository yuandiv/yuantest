# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.oms.device.views import *

router = routers.SimpleRouter()
router.register(r'', DeviceViewSet)

urlpatterns = [
    path('import', DeviceViewSet.as_view(
        {'get': 'import_data', 'post': 'import_data'})),
    path('export', DeviceViewSet.as_view({'post': 'export_data', })),
]
urlpatterns += router.urls
