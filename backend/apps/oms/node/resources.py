# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from apps.oms.host.models import Host


class NodeResouces(CustomerModelResource):
    class Meta:
        model = Host
        fields = ('name', 'address', 'port', 'username', 'password', 'os')
        import_id_fields = ('address')
