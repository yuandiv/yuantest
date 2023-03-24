# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.sms.models import ProtocolType, ProtocolFolder, ProtocolField


class ProtocolTypeResouces(resources.ModelResource):
    parent = fields.Field(column_name='parent', attribute='parent',
                          widget=ForeignKeyWidget(ProtocolFolder, field='name'))

    class Meta:
        model = ProtocolType
        fields = ('name', 'parent', 'desc', 'remark')
        import_id_fields = ('name', 'parent')
        export_order = fields


class ProtocolFieldResouces(resources.ModelResource):
    parent = fields.Field(column_name='parent', attribute='parent',
                          widget=ForeignKeyWidget(ProtocolType, field='name'))

    class Meta:
        model = ProtocolField
        fields = ('name', 'parent', 'sdx', 'type', 'length', 'desc', 'tshark', 'isjx',
                  'istl', 'issx', 'remark')
        import_id_fields = ('name', 'parent')
        export_order = fields
