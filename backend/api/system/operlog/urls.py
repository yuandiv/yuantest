# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.system.operlog.views import OperLogViewSet

router = routers.SimpleRouter()
router.register(r'operlog', OperLogViewSet)
urlpatterns = [ 
]
urlpatterns += router.urls
