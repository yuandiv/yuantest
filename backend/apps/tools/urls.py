# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers
from apps.tools.views import *

router = routers.SimpleRouter()

urlpatterns = [
    path('general', GeneralView.as_view()),
]
urlpatterns += router.urls
