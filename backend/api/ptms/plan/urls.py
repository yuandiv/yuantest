# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.plan.views import *

router = routers.SimpleRouter()
router.register(r'', PlanViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
