# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField
from apps.pts.models import Parsing


class ParsingSerializer(CustomModelSerializer):
    """
    解析用例-序列化器
    """
    product = BaseNameWritableRelatedField()
    protocol = BaseNameWritableRelatedField()
    field = BaseNameWritableRelatedField()

    class Meta:
        model = Parsing
        fields = "__all__"
        read_only_fields = ["id"]
