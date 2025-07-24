# -*- coding: utf-8 -*-

from rest_framework import routers
from .views import OfflineDocumentViewSet

router = routers.SimpleRouter()
router.register(r"", OfflineDocumentViewSet)
urlpatterns = []
urlpatterns += router.urls
