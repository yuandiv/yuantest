# -*- coding: utf-8 -*-

from os import system
from django.urls import path, include, re_path
from rest_framework import routers
from api.system.views import *
from django.contrib.auth import logout

router = routers.SimpleRouter()
router.register(r'menu', MenuViewSet)
router.register(r'button', ButtonViewSet)
router.register(r'menu_button', MenuButtonViewSet)
router.register(r'role', RoleViewSet)
router.register(r'user', UserViewSet)
router.register(r'operation_log', OperationLogViewSet)
# router.register(r'area', AreaViewSet)
router.register(r'file', FileViewSet)
router.register(r'white_list', WhiteListViewSet)
router.register(r'system_config', SystemConfigViewSet)

urlpatterns = [
    path('api_login', ApiLogin.as_view()),
    path('captcha', CaptchaView.as_view()),
    path('login', LoginView.as_view(), name='token_obtain_pair'),
    path('logout', LogoutView.as_view(), name='token_obtain_pair'),
    path('router/', include('api.system.router.urls')),
    path('dict/', include('api.system.dict.urls')),
    path('dept/', include('api.system.dept.urls')),
    
    path('login_log', LoginLogViewSet.as_view({'get': 'list'})),
    path('login_log/<int:pk>', LoginLogViewSet.as_view({'get': 'retrieve'})),
    path('role/roleId_get_menu/<int:pk>',RoleViewSet.as_view({'get': 'roleId_get_menu'})),
    path('menu/web_router', MenuViewSet.as_view({'get': 'web_router'})),
    path('user/user_info',UserViewSet.as_view({'get': 'user_info', 'put': 'update_user_info'})),
    path('user/change_password/<int:pk>',UserViewSet.as_view({'put': 'change_password'})),
    path('user/reset_password/<int:pk>',UserViewSet.as_view({'put': 'reset_password'})),
    path('user/export', UserViewSet.as_view({'post': 'export_data', })),
    path('user/import',UserViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),
    path('system_config/save_content',SystemConfigViewSet.as_view({'put': 'save_content'})),
    path('system_config/get_association_table',SystemConfigViewSet.as_view({'get': 'get_association_table'})),
    path('system_config/get_table_data/<int:pk>',SystemConfigViewSet.as_view({'get': 'get_table_data'})),
    path('system_config/get_relation_info',SystemConfigViewSet.as_view({'get': 'get_relation_info'})),  
]
urlpatterns += router.urls
