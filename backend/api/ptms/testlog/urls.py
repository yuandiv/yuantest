# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from api.ptms.testlog.views import *

router = routers.SimpleRouter()
router.register(r'', TestLogViewSet)

urlpatterns = [ 
     path('export/', TestLogViewSet.as_view({'post': 'export_data', })),
]
urlpatterns += router.urls
