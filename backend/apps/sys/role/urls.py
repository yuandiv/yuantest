# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.sys.role.views import *

router = routers.SimpleRouter()
router.register(r"role", RoleViewSet)

urlpatterns = []
urlpatterns += router.urls
