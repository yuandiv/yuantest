# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.joblog.views import *

router = routers.SimpleRouter()
router.register(r'', JobLogViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
