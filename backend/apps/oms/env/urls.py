# -*- coding: utf-8 -*-

from rest_framework import routers
from .views import *

router = routers.SimpleRouter()
router.register(r'', EnvViewSet)

urlpatterns = [
]
urlpatterns += router.urls
