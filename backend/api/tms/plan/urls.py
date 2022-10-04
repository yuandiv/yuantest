# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.tms.plan.views import *

router = routers.SimpleRouter()
router.register(r'', PlanViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
