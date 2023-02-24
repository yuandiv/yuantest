# -*- coding: utf-8 -*-

from import_export import resources
from apps.pms.models import Module


class ModuleResouces(resources.ModelResource):
    class Meta:
        model = Module
