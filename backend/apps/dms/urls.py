# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path("online/", include("apps.dms.online.urls")),
    path("offline/", include("apps.dms.offline.urls")),
]
urlpatterns += router.urls
