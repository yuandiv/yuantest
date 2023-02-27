# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget, ManyToManyWidget
from apps.pms.models import Product, Module
from apps.tms.models import Bug
from apps.sys.models import Users


class BugResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    module = fields.Field(column_name='module', attribute='module',
                          widget=ForeignKeyWidget(Module, field='name'))
    version = fields.Field(column_name='version', attribute='version',
                           widget=ForeignKeyWidget(Module, field='name'))
    towner = fields.Field(column_name='towner', attribute='towner',
                          widget=ForeignKeyWidget(Users, field='name'))
    downer = fields.Field(column_name='downer', attribute='downer',
                          widget=ForeignKeyWidget(Users, field='name'))

    class Meta:
        model = Bug
        fields = ('number', 'name', 'product', 'module', 'version', 'gravity', 'towner', 'downer', 'finished_expect', 'is_online', 'status',
                  'creator_name', 'create_time', 'remark')
        import_id_fields = ('number')
        export_order = fields
