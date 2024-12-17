# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.tms.bug.views import *

router = routers.SimpleRouter()
router.register(r"comment", BugCommentViewSet)
router.register(r"", BugViewSet)

urlpatterns = []
urlpatterns += router.urls
