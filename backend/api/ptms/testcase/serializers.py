# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.ptms.models import TestCase

class TestCaseSerializer(CustomModelSerializer):
    """
    测试用例-序列化器
    """
    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]
    