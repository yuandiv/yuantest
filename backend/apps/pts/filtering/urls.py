# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pts.filtering.views import *

router = routers.SimpleRouter()
router.register(r'', FilteringViewSet)

urlpatterns = [
    path('treeselect', FilteringViewSet.as_view({'get': 'treeselect'})),
]
urlpatterns += router.urls
