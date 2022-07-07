# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from api.system.config.views import *

router = routers.SimpleRouter()
router.register(r'', ConfigViewSet)

urlpatterns = [
    path('save_content',ConfigViewSet.as_view({'put': 'save_content'})),
    path('get_association_table',ConfigViewSet.as_view({'get': 'get_association_table'})),
    path('get_table_data/<int:pk>',ConfigViewSet.as_view({'get': 'get_table_data'})),
    path('get_relation_info',ConfigViewSet.as_view({'get': 'get_relation_info'})),
]
urlpatterns += router.urls
