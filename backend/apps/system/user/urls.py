# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.system.user.views import *

router = routers.SimpleRouter()
router.register(r'user', UserViewSet)
router.register(r'user/authUser', AuthUserViewSet)
router.register(r'user/profile', UserProfileViewSet)

urlpatterns = [
    path('get_info', UserViewSet.as_view({'get': 'get_info'})),
    path('update_info', UserViewSet.as_view({'put': 'update_info'})),
    path('export', UserViewSet.as_view({'post': 'export', })),
    path('import', UserViewSet.as_view({'get': 'import', 'post': 'import'})),
    path('<int:pk>/change_password',
         UserViewSet.as_view({'put': 'change_password'})),
    path('<int:pk>/change_status',
         UserViewSet.as_view({'put': 'change_status'})),
    path('<int:pk>/reset_password',
         UserViewSet.as_view({'put': 'reset_password'})),
    path('allocated', AuthUserViewSet.as_view({'get': 'allocated'})),
    path('unallocated', AuthUserViewSet.as_view({'get': 'unallocated'})),
    path('cancel', AuthUserViewSet.as_view({'put': 'cancel'})),
    path('cancel_all', AuthUserViewSet.as_view({'put': 'cancel_all'})),
    path('select_all', AuthUserViewSet.as_view({'put': 'select_all'})),
    path('updatePwd', UserProfileViewSet.as_view({'put': 'updatePwd'})),
    path('avatar', UserProfileViewSet.as_view({'put': 'avatar'})),
]
urlpatterns += router.urls
