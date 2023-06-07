# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from apps.oms.models import Device
from apps.sys.models import Users


class DeviceResouces(CustomerModelResource):
    class Meta:
        model = Device
        fields = ('name', 'ip', 'port', 'username', 'password', 'os')
        import_id_fields = ('ip')
