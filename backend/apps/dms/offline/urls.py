# -*- coding: utf-8 -*-

from rest_framework import routers
from .views import OfflineDocumentViewSet, OfflineDocumentFolderViewSet

router = routers.SimpleRouter()
router.register(r"", OfflineDocumentViewSet)
router.register(r"folders", OfflineDocumentFolderViewSet)
urlpatterns = []
urlpatterns += router.urls
