# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.system.login_log.views import LoginLogViewSet

router = routers.SimpleRouter()
router.register(r'', LoginLogViewSet)
urlpatterns = [ 
    path('login_log', LoginLogViewSet.as_view({'get': 'list'})),
    path('login_log/<int:pk>', LoginLogViewSet.as_view({'get': 'retrieve'})),
]
urlpatterns += router.urls
