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
    path('<int:pk>/authRole',UserViewSet.as_view({'put': 'authRole'})),
]
urlpatterns += router.urls
