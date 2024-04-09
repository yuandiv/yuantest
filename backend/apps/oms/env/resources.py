# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from .models import Env


class EnvResouces(CustomerModelResource):
    class Meta:
        model = Env
        fields = ('name', 'status', 'remark')
        import_id_fields = ('name',)
        export_order = fields
