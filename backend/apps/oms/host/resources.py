# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from .models import Host


class HostResouces(CustomerModelResource):
    class Meta:
        model = Host
        fields = ('name', 'address', 'port', 'username', 'password', 'os')
        import_id_fields = ('address')
