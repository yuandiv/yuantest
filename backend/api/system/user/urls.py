# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.system.user.views import *

router = routers.SimpleRouter()
router.register(r'', UserViewSet)

urlpatterns = [ 
    path('getInfo',UserViewSet.as_view({'get': 'getInfo'})),
    path('updateInfo',UserViewSet.as_view({'put': 'updateInfo'})),
    path('export', UserViewSet.as_view({'post': 'export_data', })),
    path('import',UserViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),  
    path('changePassword/<int:pk>',UserViewSet.as_view({'put': 'changePassword'})),
    path('<int:pk>/changeStatus',UserViewSet.as_view({'put': 'changeStatus'})),
    path('resetPassword/<int:pk>',UserViewSet.as_view({'put': 'resetPassword'})),
]
urlpatterns += router.urls
