# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path("general/", include("apps.tools.general.urls")),
    path("ai/", include("apps.tools.ai.urls")),
    path("knowledge/", include("apps.tools.knowledge.urls")),
]
urlpatterns += router.urls
