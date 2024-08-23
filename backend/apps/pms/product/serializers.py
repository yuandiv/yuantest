# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from core.relations import UserNameWritableRelatedField
from apps.pms.models import Product
from rest_framework import serializers


class ProductSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """

    owner = UserNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True
    )
    mods_count = serializers.SerializerMethodField()
    vers_count = serializers.SerializerMethodField()
    reqs_count = serializers.SerializerMethodField()
    cases_count = serializers.SerializerMethodField()
    bugs_count = serializers.SerializerMethodField()

    def get_mods_count(self, instance):
        return len(instance.module_set.all())

    def get_vers_count(self, instance):
        return len(instance.version_set.all())

    def get_reqs_count(self, instance):
        return len(instance.requirement_set.all())

    def get_cases_count(self, instance):
        return len(instance.testcase_set.all())

    def get_bugs_count(self, instance):
        return len(instance.bug_set.all())

    class Meta:
        model = Product
        fields = "__all__"
        read_only_fields = ["id"]
