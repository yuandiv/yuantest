# -*- coding: utf-8 -*-
from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField, UserNameWritableRelatedField
from apps.tms.testplan.models import TestPlan
from rest_framework import serializers


class ListTestPlanSerializer(CustomModelSerializer):
    """
    测试计划列表-序列化器
    """

    product = BaseNameWritableRelatedField()
    version = BaseNameWritableRelatedField()
    owner = UserNameWritableRelatedField()
    reqs_count = serializers.SerializerMethodField()
    cases_count = serializers.SerializerMethodField()
    bugs_count = serializers.SerializerMethodField()
    bug_rate = serializers.SerializerMethodField()
    reqs_coverage = serializers.SerializerMethodField()

    def get_reqs_count(self, instance):
        return len(instance.requirements.all())

    def get_cases_count(self, instance):
        return len(instance.testcases.all())

    def get_bugs_count(self, instance):
        related_bugs = set()
        for related_case in instance.testcases.all():
            for related_bug in related_case.bug_set.filter(version=instance.version):
                related_bugs.add(related_bug)
        return len(related_bugs)

    def get_bug_rate(self, instance):
        related_bugs = set()
        testcases = instance.testcases.all()
        for related_case in instance.testcases.iterator():
            for related_bug in related_case.bug_set.filter(version=instance.version):
                related_bugs.add(related_bug)
        return "{}%".format(
            len(related_bugs) / len(testcases) * 100 if (len(testcases) > 0) else 0
        )

    def get_reqs_coverage(self, instance):
        total_cases = 0
        requirements = instance.requirements.all()
        for requirement in instance.requirements.iterator():
            if len(requirement.testcase_set.all()) > 0:
                total_cases += 1
        return "{}%".format(
            total_cases / len(requirements) * 100 if (len(requirements) > 0) else 0
        )

    class Meta:
        model = TestPlan
        fields = "__all__"
        read_only_fields = ["id"]


class TestPlanSerializer(CustomModelSerializer):
    """
    测试计划详情-序列化器
    """

    product = BaseNameWritableRelatedField()
    version = BaseNameWritableRelatedField()
    owner = UserNameWritableRelatedField()
    requirements = BaseNameWritableRelatedField(
        required=False, allow_empty=True, many=True
    )
    testcases = BaseNameWritableRelatedField(
        required=False, allow_empty=True, many=True
    )

    class Meta:
        model = TestPlan
        fields = "__all__"
        read_only_fields = ["id"]
