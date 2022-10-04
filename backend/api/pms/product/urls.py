# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.pms.product.views import *

router = routers.SimpleRouter()
router.register(r'', ProductViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
