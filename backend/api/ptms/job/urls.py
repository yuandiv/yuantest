# -*- coding: utf-8 -*-

from rest_framework import routers
from api.ptms.job.views import *

router = routers.SimpleRouter()
router.register(r'', JobViewSet)

urlpatterns = [ 
    
]
urlpatterns += router.urls
