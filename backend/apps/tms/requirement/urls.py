# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from apps.tms.requirement.views import *

router = routers.SimpleRouter()
router.register(r'', RequirementViewSet)

urlpatterns = [
    path('<int:pk>/change_status',
         RequirementViewSet.as_view({'put': 'change_status'})),
    path('import', RequirementViewSet.as_view(
        {'get': 'import_data', 'post': 'import_data'})),
    path('export', RequirementViewSet.as_view({'post': 'export_data', })),
]
urlpatterns += router.urls
