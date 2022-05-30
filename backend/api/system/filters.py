# -*- coding: utf-8 -*-

from django_filters.rest_framework import FilterSet
from django_filters.rest_framework import BooleanFilter
from api.system.models import *

class SystemConfigFilter(FilterSet):
    """
    过滤器
    """
    parent__isnull = BooleanFilter(field_name='parent', lookup_expr="isnull")

    class Meta:
        model = SystemConfig
        fields = ['id', 'parent', 'status', 'parent__isnull']




