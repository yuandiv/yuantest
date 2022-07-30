# -*- coding: utf-8 -*-

from rest_framework import routers
from api.monitor.job.views import *

router = routers.SimpleRouter()
router.register(r'', JobViewSet)

urlpatterns = [ 
    
]
urlpatterns += router.urls
