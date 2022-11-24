# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.pms.models import Product
from api.pms.product.serializers import *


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

    @action(methods=['GET'], detail=False, permission_classes=[])
    def first(self, request, *args, **kwargs):
        instance = Product.objects.all().first()
        return JsonResponse(data=[instance], msg="获取成功")
