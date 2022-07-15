# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.system.user.views import *

router = routers.SimpleRouter()
router.register(r'', UserViewSet)

urlpatterns = [ 
    path('',UserViewSet.as_view({'get': 'getInfo', 'put': 'updateInfo'})),
    path('changePassword/<int:pk>',UserViewSet.as_view({'put': 'changePassword'})),
    path('resetPassword/<int:pk>',UserViewSet.as_view({'put': 'resetPassword'})),
    path('export', UserViewSet.as_view({'post': 'export_data', })),
    path('import',UserViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),  
]
urlpatterns += router.urls
