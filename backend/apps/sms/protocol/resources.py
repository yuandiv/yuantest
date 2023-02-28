# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.pms.models import Product, Module
from apps.sms.models import ProtocolType, ProtocolField, ProtocolTest
from apps.sys.models import Users


class ProtocolTypeResouces(resources.ModelResource):
    class Meta:
        model = ProtocolType
        fields = ('name', 'remark')
        import_id_fields = ('name',)
        export_order = fields


class ProtocolFieldResouces(resources.ModelResource):
    protocol = fields.Field(column_name='protocol', attribute='protocol',
                            widget=ForeignKeyWidget(ProtocolType, field='name'))

    class Meta:
        model = ProtocolField
        fields = ('name', 'protocol', 'sdx', 'type', 'length', 'desc',
                  'tshark', 'isjx', 'istl', 'issx', 'remark')
        import_id_fields = ('name',)
        export_order = fields


class ProtocolTestResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    module = fields.Field(column_name='module', attribute='module',
                          widget=ForeignKeyWidget(Module, field='name'))
    field = fields.Field(column_name='field', attribute='field',
                         widget=ForeignKeyWidget(ProtocolField, field='name'))

    class Meta:
        model = ProtocolTest
        fields = ('number', 'name', 'product', 'module', 'field', 'type', 'pcap',
                  'rule', 'expect', 'remark')
        import_id_fields = ('number',)
        export_order = fields
