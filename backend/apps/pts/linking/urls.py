# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pts.linking.views import *

router = routers.SimpleRouter()
router.register(r'', LinkingViewSet)

urlpatterns = [
    path('treeselect', LinkingViewSet.as_view({'get': 'treeselect'})),
]
urlpatterns += router.urls
