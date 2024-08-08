# -*- coding: utf-8 -*-

from django.contrib import admin
from .models import ProtocolType, ProtocolField, PacketType, PacketField

admin.site.register(ProtocolType)
admin.site.register(ProtocolField)
admin.site.register(PacketType)
admin.site.register(PacketField)
