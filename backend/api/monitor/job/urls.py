# -*- coding: utf-8 -*-

from rest_framework import routers
from api.monitor.online.views import *

router = routers.SimpleRouter()
router.register(r'', OnlineViewSet)

urlpatterns = [ 
    
]
urlpatterns += router.urls
