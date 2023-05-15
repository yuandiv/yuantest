# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers

router = routers.SimpleRouter()

urlpatterns = [
    path('parsing/', include('apps.pts.parsing.urls')),
    path('filtering/', include('apps.pts.filtering.urls')),
    path('linking/', include('apps.pts.linking.urls')),
    path('postfix/', include('apps.pts.postfix.urls')),
]
urlpatterns += router.urls
