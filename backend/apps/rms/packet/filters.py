from django_filters.rest_framework import FilterSet
from django_filters.filters import *
from .models import *


class PacketTypeFilterSet(FilterSet):
    start_time = DateFilter(
        field_name="create_time", lookup_expr="gte", label="开始日期"
    )
    end_time = DateFilter(field_name="create_time", lookup_expr="lt", label="结束日期")

    class Meta:
        model = PacketType
        fields = ["name", "product", "status", "start_time", "end_time"]


class PacketFieldFilterSet(FilterSet):
    start_time = DateFilter(
        field_name="create_time", lookup_expr="gte", label="开始日期"
    )
    end_time = DateFilter(field_name="create_time", lookup_expr="lt", label="结束日期")

    class Meta:
        model = PacketField
        fields = [
            "name",
            "product",
            "packet",
            "type",
            "creator",
            "status",
            "start_time",
            "end_time",
        ]
