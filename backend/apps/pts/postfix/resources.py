# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.pms.models import Product
from apps.sms.models import PacketType, PacketField
from apps.pts.models import Postfix


class PostfixResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    packet = fields.Field(column_name='packet', attribute='packet',
                          widget=ForeignKeyWidget(PacketType, field='name'))
    field = fields.Field(column_name='field', attribute='field',
                         widget=ForeignKeyWidget(PacketField, field='name'))

    class Meta:
        model = Postfix
        fields = ('name', 'remark')
        import_id_fields = ('name',)
        export_order = fields
