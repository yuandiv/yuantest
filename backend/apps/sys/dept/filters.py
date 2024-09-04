from django_filters.rest_framework import FilterSet
from django_filters.filters import *
from .models import *


class DeptFilterSet(FilterSet):
    name = CharFilter(lookup_expr="contains")

    class Meta:
        model = Dept
        fields = ["name", "status"]
