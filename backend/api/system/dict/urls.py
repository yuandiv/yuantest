# -*- coding: utf-8 -*-

from os import system
from django.urls import path
from rest_framework import routers
from api.system.dict.views import *
from django.contrib.auth import logout

router = routers.SimpleRouter()
router.register(r'dict/type', DictTypeViewSet)
router.register(r'dict/data', DictDataViewSet)

urlpatterns = [ 
    
]
urlpatterns += router.urls
