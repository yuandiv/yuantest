from django.urls import path
from rest_framework import routers

from api.system.views.white_list import WhiteListViewSet
from api.system.views.area import AreaViewSet
from api.system.views.button import ButtonViewSet
from api.system.views.dept import DeptViewSet
from api.system.views.dictionary import DictionaryViewSet
from api.system.views.file_list import FileViewSet
from api.system.views.login_log import LoginLogViewSet
from api.system.views.menu import MenuViewSet
from api.system.views.menu_button import MenuButtonViewSet
from api.system.views.operation_log import OperationLogViewSet
from api.system.views.role import RoleViewSet
from api.system.views.system_config import SystemConfigViewSet
from api.system.views.user import UserViewSet
from api.system.views.login import LoginView, CaptchaView, ApiLogin, LogoutView

from django.contrib.auth import logout

system_url = routers.SimpleRouter()
system_url.register(r'menu', MenuViewSet)
system_url.register(r'button', ButtonViewSet)
system_url.register(r'menu_button', MenuButtonViewSet)
system_url.register(r'role', RoleViewSet)
system_url.register(r'dept', DeptViewSet)
system_url.register(r'user', UserViewSet)
system_url.register(r'operation_log', OperationLogViewSet)
system_url.register(r'dictionary', DictionaryViewSet)
system_url.register(r'area', AreaViewSet)
system_url.register(r'file', FileViewSet)
system_url.register(r'white_list', WhiteListViewSet)
system_url.register(r'system_config', SystemConfigViewSet)

urlpatterns = [
    path('role/roleId_get_menu/<int:pk>', RoleViewSet.as_view({'get': 'roleId_get_menu'})),
    path('menu/web_router', MenuViewSet.as_view({'get': 'web_router'})),
    path('user/user_info', UserViewSet.as_view({'get': 'user_info', 'put': 'update_user_info'})),
    path('user/change_password/<int:pk>', UserViewSet.as_view({'put': 'change_password'})),
    path('user/reset_password/<int:pk>', UserViewSet.as_view({'put': 'reset_password'})),
    path('user/export', UserViewSet.as_view({'post': 'export_data', })),
    path('user/import', UserViewSet.as_view({'get': 'import_data', 'post': 'import_data'})),
    path('system_config/save_content', SystemConfigViewSet.as_view({'put': 'save_content'})),
    path('system_config/get_association_table', SystemConfigViewSet.as_view({'get': 'get_association_table'})),
    path('system_config/get_table_data/<int:pk>', SystemConfigViewSet.as_view({'get': 'get_table_data'})),
    path('system_config/get_relation_info', SystemConfigViewSet.as_view({'get': 'get_relation_info'})),
    path('login_log', LoginLogViewSet.as_view({'get': 'list'})),
    path('login_log/<int:pk>', LoginLogViewSet.as_view({'get': 'retrieve'})),
    path('login', LoginView.as_view(), name='token_obtain_pair'),
    path('logout', LogoutView.as_view(), name='token_obtain_pair'),
    path('captcha', CaptchaView.as_view()),
    path('api_login', ApiLogin.as_view()),
]
urlpatterns += system_url.urls
