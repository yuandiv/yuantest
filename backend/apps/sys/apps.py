# -*- coding: utf-8 -*-

from django.apps import AppConfig


class SystemConfig(AppConfig):

    name = "apps.sys"

    def ready(self):
        import apps.sys.signals_handlers  # noqa: F401
