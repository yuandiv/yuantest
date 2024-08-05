# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pms.module.views import *

router = routers.SimpleRouter()
router.register(r"", ModuleViewSet)

urlpatterns = [
    path("prefix/", ModuleViewSet.as_view({"get": "prefix"})),
    path("treeselect/", ModuleViewSet.as_view({"get": "treeselect"})),
]
urlpatterns += router.urls
