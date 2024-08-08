# -*- coding: utf-8 -*-

from django.contrib import admin
from .models import (
    Config,
    Dept,
    DictType,
    DictData,
    FileList,
    LoginLog,
    Menu,
    Notice,
    OperLog,
    Post,
    Users,
    Role,
    WhiteList,
)

admin.site.register(Config)
admin.site.register(Dept)
admin.site.register(DictType)
admin.site.register(DictData)
admin.site.register(FileList)
admin.site.register(LoginLog)
admin.site.register(Menu)
admin.site.register(Notice)
admin.site.register(OperLog)
admin.site.register(Post)
admin.site.register(Users)
admin.site.register(Role)
admin.site.register(WhiteList)
