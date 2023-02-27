# -*- coding: utf-8 -*-

from import_export import resources
from apps.pms.models import Product


class ProductResouces(resources.ModelResource):
    class Meta:
        model = Product
        fields = ('name', 'number', 'type', 'remark')
        import_id_fields = ('name')
        export_order = fields
