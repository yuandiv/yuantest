# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.sys.notice.views import *

router = routers.SimpleRouter()
router.register(r"", NoticeViewSet)

urlpatterns = []
urlpatterns += router.urls
