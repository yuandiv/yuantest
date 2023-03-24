# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('product/', include('apps.pms.product.urls')),
    path('version/', include('apps.pms.version.urls')),
    path('module/', include('apps.pms.module.urls')),
    path('requirement/', include('apps.pms.requirement.urls')),
]
urlpatterns += router.urls
