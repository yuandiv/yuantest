# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.system.user.views import *

router = routers.SimpleRouter()
router.register(r'', UserViewSet)

urlpatterns = [ 
    path('',UserViewSet.as_view({'get': 'get_info', 'put': 'update_info'})),
    path('change_password/<int:pk>',UserViewSet.as_view({'put': 'change_password'})),
    path('reset_password/<int:pk>',UserViewSet.as_view({'put': 'reset_password'})),
    path('export', UserViewSet.as_view({'post': 'export_data', })),
    path('import',UserViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),  
]
urlpatterns += router.urls
