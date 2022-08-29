# -*- coding: utf-8 -*-

from rest_framework import routers
from api.system.post.views import *

router = routers.SimpleRouter()
router.register(r'post', PostViewSet)

urlpatterns = [ 
    
]
urlpatterns += router.urls
