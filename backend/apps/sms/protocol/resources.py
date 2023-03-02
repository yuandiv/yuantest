# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.sms.models import Protocol


class ProtocolResouces(resources.ModelResource):
    class Meta:
        model = Protocol
        fields = ('name', 'remark')
        import_id_fields = ('name',)
        export_order = fields
