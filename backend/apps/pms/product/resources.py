# -*- coding: utf-8 -*-

from core.resources import CustomerModelResource
from apps.pms.models import Product


class ProductResouces(CustomerModelResource):
    class Meta:
        model = Product
        fields = ('name', 'number', 'type', 'remark')
        import_id_fields = ('name')
        export_order = fields
