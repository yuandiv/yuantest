# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.tms.testcase.views import *

router = routers.SimpleRouter()
router.register(r'', TestCaseViewSet)

urlpatterns = [
]
urlpatterns += router.urls
