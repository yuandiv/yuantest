# -*- coding: utf-8 -*-

from rest_framework import routers
from apps.pms.requirement.views import *

router = routers.SimpleRouter()
router.register(r"", RequirementViewSet)

urlpatterns = []
urlpatterns += router.urls
