# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.sms.models import PacketType, PacketField
from apps.pms.models import Product


class PacketTypeResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))

    class Meta:
        model = PacketType
        fields = ('name', 'product', 'desc', 'remark')
        import_id_fields = ('product', 'name')
        export_order = fields


class PacketFieldResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    packet = fields.Field(column_name='packet', attribute='packet',
                          widget=ForeignKeyWidget(PacketType, field='name'))

    class Meta:
        model = PacketField
        fields = ('name', 'product', 'packet', 'sdx', 'type', 'length', 'desc', 'tshark', 'isjx',
                  'istl', 'issx', 'remark')
        import_id_fields = ('product', 'packet', 'name')
        export_order = fields
