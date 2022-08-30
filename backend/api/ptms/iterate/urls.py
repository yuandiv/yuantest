# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.iterate.views import *

router = routers.SimpleRouter()
router.register(r'', IterateViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
