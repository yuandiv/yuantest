# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.sys.router.views import *

router = routers.SimpleRouter()
router.register(r"", RouterViewSet)

urlpatterns = []
urlpatterns += router.urls
