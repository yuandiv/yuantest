# -*- coding: utf-8 -*-

from rest_framework import serializers
from core.serializers import CustomModelSerializer
from core.relations import (
    BaseNameWritableRelatedField, UserNameWritableRelatedField)
from .models import Bug
from apps.pms.requirement.serializers import RequirementSummarySerializer


class BugSerializer(CustomModelSerializer):
    """
    缺陷管理-序列化器
    """
    product = BaseNameWritableRelatedField()
    version = BaseNameWritableRelatedField()
    module = BaseNameWritableRelatedField()
    towner = UserNameWritableRelatedField()
    downer = UserNameWritableRelatedField()
    tcs = BaseNameWritableRelatedField(many=True)
    reqs = serializers.SerializerMethodField()

    def get_reqs(self, instance):
        related_reqs = set()
        for related_case in instance.bug_set.all():
            for related_bug in related_case.testcase_set.all():
                related_reqs.add(related_bug)
        related_reqs_serializer = RequirementSummarySerializer(
            related_reqs, many=True)
        return related_reqs_serializer.data

    class Meta:
        model = Bug
        fields = "__all__"
        read_only_fields = ["id"]


class BugSummarySerializer(CustomModelSerializer):
    """
    缺陷编号-序列化器
    """

    class Meta:
        model = Bug
        fields = ('id', 'number')
