"""yuantest URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/4.0/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.urls import include, path
from api import views
from rest_framework import routers

router = routers.SimpleRouter()
router.register(r'menu', views.MenuViewSet)
router.register(r'button', views.ButtonViewSet)
router.register(r'menu_button', views.MenuButtonViewSet)
router.register(r'role', views.RoleViewSet)
router.register(r'dept', views.DeptViewSet)
router.register(r'user', views.UserViewSet)
router.register(r'operation_log', views.OperationLogViewSet)
router.register(r'dictionary', views.DictionaryViewSet)
router.register(r'area', views.AreaViewSet)
router.register(r'file', views.FileViewSet)
router.register(r'api_white_list', views.ApiWhiteListViewSet)
router.register(r'system_config', views.SystemConfigViewSet)

# Wire up our API using automatic URL routing.
# Additionally, we include login URLs for the browsable API.
urlpatterns = [
    path('',include(router.urls)),
    # path('captcha',views.CaptchaAPIView.as_view()),
    # path('login',views.LoginAPIView.as_view()),
    # path('logout',views.LogoutAPIView.as_view()),
    # path('getInfo',views.GetInfoAPIView.as_view()),
    # path('getRouters',views.GetRoutersAPIView.as_view()),
    # path('register',views.RegisterAPIView.as_view()),
    # path('reset-password',views.ResetPasswordAPIView.as_view()),
    path('role/roleId_get_menu/<int:pk>/', views.RoleViewSet.as_view({'get': 'roleId_get_menu'})),
    path('menu/web_router/', views.MenuViewSet.as_view({'get': 'web_router'})),
    path('user/user_info/', views.UserViewSet.as_view({'get': 'user_info', 'put': 'update_user_info'})),
    path('user/change_password/<int:pk>/', views.UserViewSet.as_view({'put': 'change_password'})),
    path('user/reset_password/<int:pk>/', views.UserViewSet.as_view({'put': 'reset_password'})),
    path('user/export/', views.UserViewSet.as_view({'post': 'export_data', })),
    path('user/import/', views.UserViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),
    path('system_config/save_content/', views.SystemConfigViewSet.as_view({'put': 'save_content'})),
    path('system_config/get_association_table/', views.SystemConfigViewSet.as_view({'get': 'get_association_table'})),
    path('system_config/get_table_data/<int:pk>/', views.SystemConfigViewSet.as_view({'get': 'get_table_data'})),
    path('system_config/get_relation_info/', views.SystemConfigViewSet.as_view({'get': 'get_relation_info'})),
    path('login_log/', views.LoginLogViewSet.as_view({'get': 'list'})),
    path('login_log/<int:pk>/', views.LoginLogViewSet.as_view({'get': 'retrieve'})),
]