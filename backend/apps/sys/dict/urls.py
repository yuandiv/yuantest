# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.sys.dict.views import DictTypeViewSet, DictDataViewSet

router = routers.SimpleRouter()
router.register(r"type", DictTypeViewSet)
router.register(r"data", DictDataViewSet)

urlpatterns = []
urlpatterns += router.urls
