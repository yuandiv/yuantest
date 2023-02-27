# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.oms.models import Device
from apps.sys.models import Users


class DeviceResouces(resources.ModelResource):
    class Meta:
        model = Device
        fields = ('name', 'ip', 'port', 'username', 'password', 'os')
        import_id_fields = ('ip')
