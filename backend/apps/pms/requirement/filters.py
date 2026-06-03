from django_filters.rest_framework import FilterSet
from django_filters.filters import *
from .models import *
from apps.tms.models import TestPlan


class RequirementFilterSet(FilterSet):
    name = CharFilter(lookup_expr="contains")
    start_time = DateFilter(
        field_name="create_time", lookup_expr="gte", label="开始日期"
    )
    end_time = DateFilter(field_name="create_time", lookup_expr="lt", label="结束日期")

    testplan = CharFilter(method="search_by_testplan", label="测试计划")

    def search_by_testplan(self, queryset, field, value):
        requirement_list = (
            TestPlan.objects.filter(id=value)
            .first()
            .requirements.values_list("id", flat=True)
        )
        return queryset.filter(id__in=requirement_list)

    class Meta:
        model = Requirement
        fields = [
            "name",
            "product",
            "module",
            "classify",
            "priority",
            "creator",
            "status",
            "start_time",
            "end_time",
            "testplan",
        ]


class RequirementOperateFilterSet(FilterSet):
    class Meta:
        model = RequirementOperate
        fields = ["requirement", "operation"]
