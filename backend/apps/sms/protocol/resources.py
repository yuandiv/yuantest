# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.sms.models import ProtocolType, ProtocolField
from apps.pms.models import Product


class ProtocolTypeResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))

    class Meta:
        model = ProtocolType
        fields = ('name', 'product', 'desc', 'remark')
        import_id_fields = ('name', 'product', )
        export_order = fields


class ProtocolFieldResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    protocol = fields.Field(column_name='protocol', attribute='protocol',
                            widget=ForeignKeyWidget(ProtocolType, field='name'))

    class Meta:
        model = ProtocolField
        fields = ('name', 'product', 'protocol', 'sdx', 'type', 'length', 'desc', 'tshark', 'isjx',
                  'istl', 'issx', 'remark')
        import_id_fields = ('name', 'protocol', 'product', )
        export_order = fields
