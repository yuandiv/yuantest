
# -*- coding: utf-8 -*-

from django.urls import path, re_path


from core.consumers import SystemNotificationConsumer
from apps.tools.consumers import ConsoleConsumer
from apps.oms.device.consumers import TerminalConsumer

websocket_urlpatterns = [
    re_path(r'ws/notice/$', SystemNotificationConsumer.as_asgi()),
    re_path(r'ws/console/(?P<func_name>[^/]+)/(?P<user_id>[^/]+)/$',
            ConsoleConsumer.as_asgi()),
    re_path(r'^ws/webssh/$', TerminalConsumer.as_asgi()),
]
