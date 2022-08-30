# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.product.views import *

router = routers.SimpleRouter()
router.register(r'', ProductViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
