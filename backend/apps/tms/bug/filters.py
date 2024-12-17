from django_filters.rest_framework import FilterSet
from django_filters.filters import *
from .models import *


class BugFilterSet(FilterSet):
    name = CharFilter(lookup_expr="contains")
    start_time = DateFilter(
        field_name="create_time", lookup_expr="gte", label="开始日期"
    )
    end_time = DateFilter(field_name="create_time", lookup_expr="lt", label="结束日期")

    class Meta:
        model = Bug
        fields = [
            "number",
            "name",
            "product",
            "module",
            "version",
            "type",
            "priority",
            "gravity",
            "owner",
            "creator",
            "status",
            "start_time",
            "end_time",
        ]


class BugCommentFilterSet(FilterSet):

    class Meta:
        model = BugComment
        fields = [
            "bug",
        ]
