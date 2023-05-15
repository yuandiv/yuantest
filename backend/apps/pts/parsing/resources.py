# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.pms.models import Product
from apps.sms.models import ProtocolType, ProtocolField
from apps.pts.models import Parsing


class ParsingResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    protocol = fields.Field(column_name='protocol', attribute='protocol',
                            widget=ForeignKeyWidget(ProtocolType, field='name'))
    field = fields.Field(column_name='field', attribute='field',
                         widget=ForeignKeyWidget(ProtocolField, field='name'))

    class Meta:
        model = Parsing
        fields = ('number', 'name', 'product', 'protocol',
                  'field', 'pcap', 'expect', 'remark')
        import_id_fields = ('product', 'protocol', 'field', 'name')
        export_order = fields
