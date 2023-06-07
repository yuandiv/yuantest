# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from import_export.fields import Field
from import_export.widgets import ForeignKeyWidget
from apps.pms.models import Product, Module, Version
from apps.tms.models import Bug
from apps.sys.models import Users


class BugResouces(CustomerModelResource):
    product = Field(attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    module = Field(attribute='module',
                          widget=ForeignKeyWidget(Module, field='name'))
    version = Field(attribute='version',
                           widget=ForeignKeyWidget(Version, field='name'))
    towner = Field(attribute='towner',
                          widget=ForeignKeyWidget(Users, field='name'))
    downer = Field(attribute='downer',
                          widget=ForeignKeyWidget(Users, field='name'))

    class Meta:
        model = Bug
        fields = ('number', 'name', 'product', 'module', 'version', 'gravity',
                  'towner', 'downer', 'finished_expect', 'is_online', 'status', 'remark')
        import_id_fields = ('number',)
        export_order = fields
