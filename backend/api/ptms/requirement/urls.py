# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.requirement.views import *

router = routers.SimpleRouter()
router.register(r'', RequirementViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
