# -*- coding: utf-8 -*-
from core.viewset import CustomModelViewSet
from apps.pms.models import Product
from apps.pms.product.serializers import *
from apps.pms.product.resources import *
from apps.pms.product.filters import *


class ProductViewSet(CustomModelViewSet):
    """
    产品管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = Product.objects.all()
    list_serializer_class = ListProductSerializer
    serializer_class = ProductSerializer
    create_serializer_class = CreateUpdateProductSerializer
    update_serializer_class = CreateUpdateProductSerializer
    filter_class = ProductFilter
    import_resources = ProductResouces
    export_resources = ProductResouces
