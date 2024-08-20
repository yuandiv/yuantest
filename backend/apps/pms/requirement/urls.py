# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pms.requirement.views import *

router = routers.SimpleRouter()
router.register(r"", RequirementViewSet)

urlpatterns = [
    path("treeselect/", RequirementViewSet.as_view({"get": "treeselect"})),
]
urlpatterns += router.urls
