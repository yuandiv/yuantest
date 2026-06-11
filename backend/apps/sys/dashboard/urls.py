# -*- coding: utf-8 -*-

from rest_framework import routers
from .views import DashboardViewSet

router = routers.SimpleRouter()
router.register(r"dashboard", DashboardViewSet, basename="dashboard")

urlpatterns = []
urlpatterns += router.urls
