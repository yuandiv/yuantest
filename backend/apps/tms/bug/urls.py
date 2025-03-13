# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.tms.bug.views import (
    BugViewSet,
    BugOperateViewSet,
    BugCommentViewSet,
)

router = routers.SimpleRouter()
router.register(r"operate", BugOperateViewSet)
router.register(r"comment", BugCommentViewSet)
router.register(r"", BugViewSet)

urlpatterns = []
urlpatterns += router.urls
