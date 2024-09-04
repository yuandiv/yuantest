from django_filters.rest_framework import FilterSet
from django_filters.filters import *
from .models import *


class DictTypeFilterSet(FilterSet):
    name = CharFilter(lookup_expr="contains")
    type = CharFilter(lookup_expr="contains")
    start_time = DateFilter(
        field_name="create_time", lookup_expr="gte", label="开始日期"
    )
    end_time = DateFilter(field_name="create_time", lookup_expr="lt", label="结束日期")

    class Meta:
        model = DictType
        fields = ["name", "type", "status", "start_time", "end_time"]


class DictDataFilterSet(FilterSet):
    type = CharFilter(lookup_expr="contains")
    label = CharFilter(lookup_expr="contains")
    start_time = DateFilter(
        field_name="create_time", lookup_expr="gte", label="开始日期"
    )
    end_time = DateFilter(field_name="create_time", lookup_expr="lt", label="结束日期")

    class Meta:
        model = DictData
        fields = ["type", "label", "status", "start_time", "end_time"]
