# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.pms.requirement.views import *

router = routers.SimpleRouter()
router.register(r'', RequirementViewSet)

urlpatterns = [
    path('<int:pk>/change_status',
         RequirementViewSet.as_view({'put': 'change_status'})),
]
urlpatterns += router.urls
