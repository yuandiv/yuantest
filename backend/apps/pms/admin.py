# -*- coding: utf-8 -*-

from django.contrib import admin
from .models import Product, Module, Version, Requirement

admin.site.register(Product)
admin.site.register(Module)
admin.site.register(Version)
admin.site.register(Requirement)
