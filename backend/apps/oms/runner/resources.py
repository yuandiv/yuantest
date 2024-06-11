# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from .models import Runner


class RunnerResouces(CustomerModelResource):
    class Meta:
        model = Runner
        fields = ('name', 'address', 'port', 'username', 'password', 'os')
        import_id_fields = ('address')
