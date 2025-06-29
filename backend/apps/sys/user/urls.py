# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.sys.user.views import *

router = routers.SimpleRouter()
router.register(r"notification", UserNotificationViewSet)
router.register(r"", UserViewSet)

urlpatterns = []
urlpatterns += router.urls
