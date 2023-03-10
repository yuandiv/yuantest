# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.sms.models import Protocol


class ProtocolResouces(resources.ModelResource):
    parent = fields.Field(column_name='parent', attribute='parent',
                          widget=ForeignKeyWidget(Protocol, field='name'))

    class Meta:
        model = Protocol
        fields = ('name', 'mode', 'parent', 'sdx', 'type', 'length', 'desc', 'tshark', 'isjx',
                  'istl', 'issx', 'remark')
        import_id_fields = ('name', 'parent')
        export_order = fields
