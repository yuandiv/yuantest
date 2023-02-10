# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse
from apps.pms.models import Product
from apps.pms.product.serializers import *


class ProductViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Product.objects.all()
    serializer_class = ProductSerializer
    create_serializer_class = ProductCreateUpdateSerializer
    update_serializer_class = ProductCreateUpdateSerializer
    import_serializer_class = ProductImportSerializer
    export_serializer_class = ProductExportSerializer
    import_field_dict = ProductImportSerializer.import_field_dict
    export_field_label = ProductExportSerializer.export_field_label

    @action(methods=['GET'], detail=False, permission_classes=[])
    def first(self, request, *args, **kwargs):
        instance = Product.objects.all().first()
        return JsonResponse(data=[instance], msg="获取成功")
