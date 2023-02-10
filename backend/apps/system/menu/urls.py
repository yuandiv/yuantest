# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.system.menu.views import MenuViewSet

router = routers.SimpleRouter()
router.register(r'menu', MenuViewSet)

urlpatterns = [
    path('treeselect', MenuViewSet.as_view({'get': 'treeselect'})),
]
urlpatterns += router.urls
