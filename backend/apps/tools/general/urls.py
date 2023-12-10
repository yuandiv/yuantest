# -*- coding: utf-8 -*-

from rest_framework import routers
from django.urls import path
from .views import *

router = routers.SimpleRouter()

urlpatterns = [
    path('general/', GeneralView.as_view()),
]
urlpatterns += router.urls
