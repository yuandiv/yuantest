# -*- coding: utf-8 -*-

from import_export import resources
from apps.pms.models import Product


class ProductResouces(resources.ModelResource):
    class Meta:
        model = Product
