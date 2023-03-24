# -*- coding: utf-8 -*-
from apps.pms.models import Requirement
from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField, UserNameWritableRelatedField


class RequirementSerializer(CustomModelSerializer):
    """
    产品需求-查询序列化器
    """
    product = BaseNameWritableRelatedField()
    module = BaseNameWritableRelatedField()
    parent = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    owner = UserNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    reviewers = UserNameWritableRelatedField(many=True)

    class Meta:
        model = Requirement
        fields = "__all__"
        read_only_fields = ["id"]
