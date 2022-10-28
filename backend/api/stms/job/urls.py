# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.stms.job.views import *

router = routers.SimpleRouter()
router.register(r'', JobViewSet)

urlpatterns = [
    path('run', JobViewSet.as_view({'put': 'run'})),
]
urlpatterns += router.urls
