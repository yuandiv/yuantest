# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.system.file_list.views import FileViewSet

router = routers.SimpleRouter()
router.register(r'file', FileViewSet)
urlpatterns = [ 
    
]
urlpatterns += router.urls
