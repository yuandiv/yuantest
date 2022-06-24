# -*- coding: utf-8 -*-

from os import system
from django.urls import path
from rest_framework import routers
from api.system.dict.views import *
from django.contrib.auth import logout

router = routers.SimpleRouter()
router.register(r'type', DictTypeViewSet)
router.register(r'data', DictDataViewSet)

urlpatterns = [ 
    path('data/type/<str:type>',DictDataViewSet.as_view({'get':'get_type_data'})),
]
urlpatterns += router.urls
