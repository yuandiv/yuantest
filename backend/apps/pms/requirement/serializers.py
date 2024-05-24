# -*- coding: utf-8 -*-
from rest_framework import serializers
from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField, UserNameWritableRelatedField
from apps.pms.models import Requirement
from apps.tms.bug.serializers import BugSummarySerializer


class RequirementSerializer(CustomModelSerializer):
    """
    产品需求-查询序列化器
    """
    product = BaseNameWritableRelatedField()
    parent = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    module = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    version = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    owner = UserNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    reviewers = UserNameWritableRelatedField(many=True)
    testcase_set = BaseNameWritableRelatedField(many=True)
    bugs = serializers.SerializerMethodField()

    def get_bugs(self, instance):
        related_bugs = set()
        for related_case in instance.testcase_set.all():
            for related_bug in related_case.bug_set.all():
                related_bugs.add(related_bug)
        related_bugs_serializer = BugSummarySerializer(
            related_bugs, many=True)
        return related_bugs_serializer.data

    class Meta:
        model = Requirement
        fields = "__all__"
        read_only_fields = ["id"]


class RequirementSummarySerializer(CustomModelSerializer):
    class Meta:
        model = Requirement
        fields = ('id', 'name')
