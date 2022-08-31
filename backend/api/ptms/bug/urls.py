# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.bug.views import *

router = routers.SimpleRouter()
router.register(r'', BugViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
