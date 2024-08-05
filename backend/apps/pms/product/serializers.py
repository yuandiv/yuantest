# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import UserNameWritableRelatedField
from apps.pms.models import Product


class ProductSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """

    owner = UserNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True
    )

    class Meta:
        model = Product
        fields = "__all__"
        read_only_fields = ["id"]
