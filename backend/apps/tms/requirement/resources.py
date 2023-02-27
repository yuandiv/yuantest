# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget, ManyToManyWidget
from apps.pms.models import Product, Module
from apps.tms.models import Requirement
from apps.sys.models import Users


class RequirementResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    module = fields.Field(column_name='module', attribute='module',
                          widget=ForeignKeyWidget(Module, field='name'))
    owner = fields.Field(column_name='owner', attribute='owner',
                         widget=ForeignKeyWidget(Users, field='name'))

    class Meta:
        model = Requirement
        fields = ('name', 'product', 'module', 'owner', 'priority', 'come_from', 'type', 'desc', 'criteria', 'status',
                  'creator_name', 'create_time', 'remark')
        import_id_fields = ('name')
        export_order = fields
