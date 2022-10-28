# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.stms.testcase.views import *

router = routers.SimpleRouter()
router.register(r'', TestCaseViewSet)

urlpatterns = [
    path('import', TestCaseViewSet.as_view(
        {'get': 'import_data', 'post': 'import_data'})),
    path('export', TestCaseViewSet.as_view({'post': 'export_data', })),
]
urlpatterns += router.urls
