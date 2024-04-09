# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.tms.testplan.views import *

router = routers.SimpleRouter()
router.register(r'', TestPlanViewSet)

urlpatterns = [
]
urlpatterns += router.urls
