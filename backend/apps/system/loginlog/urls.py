# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.system.loginlog.views import LoginLogViewSet

router = routers.SimpleRouter()
router.register(r'loginlog', LoginLogViewSet)
urlpatterns = [
]
urlpatterns += router.urls
