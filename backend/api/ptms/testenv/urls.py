# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.testenv.views import *

router = routers.SimpleRouter()
router.register(r'', TestEnvViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
