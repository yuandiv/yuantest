# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.system.menu.views import MenuViewSet

router = routers.SimpleRouter()
router.register(r'', MenuViewSet)

urlpatterns = [ 

]
urlpatterns += router.urls
