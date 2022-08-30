# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.feature.views import *

router = routers.SimpleRouter()
router.register(r'', FeatureViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
