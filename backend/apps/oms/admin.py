# -*- coding: utf-8 -*-

from django.contrib import admin
from .models import Env, Host, Node, Hawkeye

admin.site.register(Env)
admin.site.register(Host)
admin.site.register(Node)
admin.site.register(Hawkeye)
