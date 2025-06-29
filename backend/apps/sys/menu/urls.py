# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.sys.menu.views import MenuViewSet

router = routers.SimpleRouter()
router.register(r"", MenuViewSet)

urlpatterns = []
urlpatterns += router.urls
