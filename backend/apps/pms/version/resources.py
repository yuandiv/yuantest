# -*- coding: utf-8 -*-

from import_export import resources, fields
from import_export.widgets import ForeignKeyWidget
from apps.pms.models import Version, Product
from apps.sys.models import Users


class VersionResouces(resources.ModelResource):
    product = fields.Field(column_name='product', attribute='product',
                           widget=ForeignKeyWidget(Product, field='name'))
    parent = fields.Field(column_name='parent', attribute='parent',
                          widget=ForeignKeyWidget(Version, field='name'))
    owner = fields.Field(column_name='owner', attribute='owner',
                         widget=ForeignKeyWidget(Users, field='name'))

    class Meta:
        model = Version
        fields = ('name', 'product', 'parent', 'source',
                  'download', 'owner', 'remark')
        import_id_fields = ('product', 'name')
        export_order = fields
