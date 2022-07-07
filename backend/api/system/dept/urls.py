# -*- coding: utf-8 -*-

from os import system
from django.urls import path
from rest_framework import routers
from api.system.dept.views import *
from django.contrib.auth import logout

router = routers.SimpleRouter()
router.register(r'dept', DeptViewSet)

urlpatterns = [ 
    path('treeselect',DeptViewSet.as_view({'get':'treeselect'})),
    path('exclude/<int:pk>',DeptViewSet.as_view({'get':'exclude'})),
]
urlpatterns += router.urls
