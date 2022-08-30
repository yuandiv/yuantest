# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.version.views import *

router = routers.SimpleRouter()
router.register(r'', VersionViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
