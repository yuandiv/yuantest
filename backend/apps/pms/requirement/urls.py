# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.pms.requirement.views import *

router = routers.SimpleRouter()
router.register(r"", RequirementViewSet)

urlpatterns = [
    path(
        "<str:pk>/change_status/", RequirementViewSet.as_view({"put": "change_status"})
    ),
]
urlpatterns += router.urls
