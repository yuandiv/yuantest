# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pms.product.views import *

router = routers.SimpleRouter()
router.register(r'', ProductViewSet)

urlpatterns = [
    path('first', ProductViewSet.as_view({'get': 'first'})),
]
urlpatterns += router.urls
