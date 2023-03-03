# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.sms.interface.views import *

router = routers.SimpleRouter()
router.register(r'', InterfaceViewSet)

urlpatterns = [
    path('treeselect',
         InterfaceViewSet.as_view({'get': 'treeselect'})),
]
urlpatterns += router.urls
