# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.system.user.views import *

router = routers.SimpleRouter()
router.register(r'', UserViewSet)

urlpatterns = [ 
    path('get_info',UserViewSet.as_view({'get': 'get_info'})),
    path('update_info',UserViewSet.as_view({'put': 'update_info'})),
    path('export', UserViewSet.as_view({'post': 'export', })),
    path('import',UserViewSet.as_view({'get': 'import', 'post': 'import'})), 
    path('<int:pk>/change_password',UserViewSet.as_view({'put': 'change_password'})),
    path('<int:pk>/change_status',UserViewSet.as_view({'put': 'change_status'})),
    path('<int:pk>/reset_password',UserViewSet.as_view({'put': 'reset_password'})),
    path('authUser/allocated',UserViewSet.as_view({'get': 'allocated'})),
    path('authUser/unallocated',UserViewSet.as_view({'get': 'unallocated'})),
    path('authUser/cancel',UserViewSet.as_view({'put': 'cancel'})),
    path('authUser/cancel_all',UserViewSet.as_view({'put': 'cancel_all'})),
    path('authUser/select_all',UserViewSet.as_view({'put': 'select_all'})),   
]
urlpatterns += router.urls
