# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.sys.filelist.views import FileViewSet

router = routers.SimpleRouter()
router.register(r"file", FileViewSet)
urlpatterns = []
urlpatterns += router.urls
