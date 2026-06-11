# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from .views import *

router = routers.SimpleRouter()
router.register(r'', OnlineDocumentViewSet)
router.register(r'folders', DocumentFolderViewSet)

urlpatterns = [
]
urlpatterns += router.urls
