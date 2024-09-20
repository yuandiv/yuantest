# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.sys.dept.views import DeptViewSet

router = routers.SimpleRouter()
router.register(r"dept", DeptViewSet)

urlpatterns = []
urlpatterns += router.urls
