# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.system.dict.models import *

class DictTypeSerializer(CustomModelSerializer):
    """
    字典-序列化器
    """
    class Meta:
        model = DictType
        fields = "__all__"
        read_only_fields = ["id"]

class DictDataSerializer(CustomModelSerializer):
    """
    字典-序列化器
    """
    class Meta:
        model = DictData
        fields = "__all__"
        read_only_fields = ["id"]
    