# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from import_export.fields import Field
from import_export.widgets import ForeignKeyWidget
from apps.pms.models import Module, Product
from apps.sys.models import Users


class ModuleResouces(CustomerModelResource):
    product = Field(attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    parent = Field(attribute='parent',
                          widget=ForeignKeyWidget(Module, field='name'))
    owner = Field(attribute='owner',
                         widget=ForeignKeyWidget(Users, field='name'))

    class Meta:
        model = Module
        fields = ('name', 'product', 'parent', 'owner', 'remark')
        import_id_fields = ('name', 'product')
        export_order = fields
