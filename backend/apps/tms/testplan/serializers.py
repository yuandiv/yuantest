# -*- coding: utf-8 -*-
from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField, UserNameWritableRelatedField
from apps.tms.testplan.models import TestPlan


class TestPlanSerializer(CustomModelSerializer):
    """
    测试计划-序列化器
    """
    product = BaseNameWritableRelatedField()
    version = BaseNameWritableRelatedField()
    owner = UserNameWritableRelatedField()
    requirements = BaseNameWritableRelatedField(
        required=False, allow_empty=True, many=True)
    testcases = BaseNameWritableRelatedField(
        required=False, allow_empty=True, many=True)

    class Meta:
        model = TestPlan
        fields = "__all__"
        read_only_fields = ["id"]
