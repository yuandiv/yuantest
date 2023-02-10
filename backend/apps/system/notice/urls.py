# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.system.notice.views import *

router = routers.SimpleRouter()
router.register(r'notice', NoticeViewSet)

urlpatterns = [

]
urlpatterns += router.urls
