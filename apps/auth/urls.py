# -*- encoding: utf-8 -*-
from django.urls import path
from .views import forgot_password, login_view, register_user
from django.contrib.auth.views import LogoutView

urlpatterns = [
    path('login/', login_view, name="login"),
    path('register/', register_user, name="register"),
    path("forgot-password/", forgot_password, name="forgot-password"),
    path("logout/", LogoutView.as_view(), name="logout")
]
