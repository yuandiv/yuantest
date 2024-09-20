# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.pms.module.views import *

router = routers.SimpleRouter()
router.register(r"", ModuleViewSet)

urlpatterns = []
urlpatterns += router.urls
