# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.protocol.views import *

router = routers.SimpleRouter()
router.register(r'type', ProtocolTypeViewSet)
router.register(r'field', ProtocolFieldViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
