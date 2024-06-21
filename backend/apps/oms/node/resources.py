# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from .models import Node


class NodeResouces(CustomerModelResource):
    class Meta:
        model = Node
        fields = ('name', 'address', 'port', 'username', 'password', 'os')
        import_id_fields = ('address')
