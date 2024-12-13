from django_filters.rest_framework import FilterSet
from django_filters.filters import *
from .models import *


class UsersFilterSet(FilterSet):
    name = CharFilter(lookup_expr="contains")
    username = CharFilter(lookup_expr="contains")
    email = CharFilter(lookup_expr="contains")
    mobile = CharFilter(lookup_expr="contains")
    start_time = DateFilter(
        field_name="create_time", lookup_expr="gte", label="开始日期"
    )
    end_time = DateFilter(field_name="create_time", lookup_expr="lt", label="结束日期")

    class Meta:
        model = Users
        fields = [
            "name",
            "username",
            "email",
            "mobile",
            "start_time",
            "end_time",
            "dept",
        ]
