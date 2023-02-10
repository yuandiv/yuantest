# -*- coding: utf-8 -*-

from django.urls import path
from rest_framework import routers
from apps.system.dept.views import DeptViewSet

router = routers.SimpleRouter()
router.register(r'dept', DeptViewSet)

urlpatterns = [
    path('treeselect/', DeptViewSet.as_view({'get': 'treeselect'})),
    path('exclude/<int:pk>', DeptViewSet.as_view({'get': 'exclude'})),
]
urlpatterns += router.urls
