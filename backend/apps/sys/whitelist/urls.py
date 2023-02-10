# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.sys.router.views import *
from apps.sys.whitelist.views import WhiteListViewSet

router = routers.SimpleRouter()
router.register(r'whitelist', WhiteListViewSet)

urlpatterns = [
]
urlpatterns += router.urls
