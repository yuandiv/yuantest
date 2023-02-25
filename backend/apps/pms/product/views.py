# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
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

    @action(methods=['GET'], detail=False, permission_classes=[])
    def first(self, request, *args, **kwargs):
        instance = Product.objects.all().first()
        return JsonResponse(data=[instance], msg="获取成功")
