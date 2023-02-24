# -*- coding: utf-8 -*-

from import_export import resources
from pms.models import Product


class ProductResouces(resources.ModelResource):
    class Meta:
        model = Product
