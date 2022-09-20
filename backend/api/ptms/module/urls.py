# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.module.views import *

router = routers.SimpleRouter()
router.register(r'', ModuleViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
