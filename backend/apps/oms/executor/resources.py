# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from .models import Executor


class ExecutorResouces(CustomerModelResource):
    class Meta:
        model = Executor
        fields = ('name', 'address', 'port', 'username', 'password', 'os')
        import_id_fields = ('address')
