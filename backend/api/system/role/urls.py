# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from api.system.role.views import *

router = routers.SimpleRouter()
router.register(r'role', RoleViewSet)

urlpatterns = [ 
    # path('roleId_get_menu/<int:pk>',RoleViewSet.as_view({'get': 'roleId_get_menu'})),
]
urlpatterns += router.urls
