# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('product/',include('api.pms.product.urls')),
    path('version/',include('api.pms.version.urls')),
    path('module/',include('api.pms.module.urls')),
    path('requirement/',include('api.pms.requirement.urls')),
]
urlpatterns += router.urls
