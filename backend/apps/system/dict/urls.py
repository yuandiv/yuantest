# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.system.dict.views import DictTypeViewSet, DictDataViewSet

router = routers.SimpleRouter()
router.register(r'dict/type', DictTypeViewSet)
router.register(r'dict/data', DictDataViewSet)

urlpatterns = [

]
urlpatterns += router.urls
