# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.library.views import *

router = routers.SimpleRouter()
router.register(r'', LibraryViewSet)

urlpatterns = [ 
 
]
urlpatterns += router.urls
