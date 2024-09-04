from django_filters.rest_framework import FilterSet
from django_filters.filters import *
from .models import *


class AnalysisJobFilterSet(FilterSet):
    name = CharFilter(lookup_expr="contains")
    start_time = DateFilter(
        field_name="create_time", lookup_expr="gte", label="开始日期"
    )
    end_time = DateFilter(field_name="create_time", lookup_expr="lt", label="结束日期")

    class Meta:
        model = AnalysisJob
        fields = ["name", "status", "start_time", "end_time"]


class AnalysisFileFilterSet(FilterSet):
    name = CharFilter(lookup_expr="contains")

    class Meta:
        model = AnalysisFile
        fields = ["name", "job", "creator"]


class AnalysisInfoFilterSet(FilterSet):
    name = CharFilter(lookup_expr="contains")

    class Meta:
        model = AnalysisInfo
        fields = ["job", "sip", "sport", "dip", "dport", "proto", "info"]
