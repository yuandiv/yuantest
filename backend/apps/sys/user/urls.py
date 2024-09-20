# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.sys.user.views import *

router = routers.SimpleRouter()
router.register(r"user", UserViewSet)

urlpatterns = []
urlpatterns += router.urls
