# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.tms.bug.views import *

router = routers.SimpleRouter()
router.register(r'', BugViewSet)

urlpatterns = [
    path('import', BugViewSet.as_view(
         {'get': 'import_data', 'post': 'import_data'})),
    path('export', BugViewSet.as_view({'post': 'export_data', })),
]
urlpatterns += router.urls
