# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.pms.version.views import *

router = routers.SimpleRouter()
router.register(r"", VersionViewSet)

urlpatterns = []
urlpatterns += router.urls
