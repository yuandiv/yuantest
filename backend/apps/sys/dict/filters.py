from django_filters.rest_framework import FilterSet
from django_filters.filters import *
from .models import *


class DictTypeFilter(FilterSet):
    start_time = DateFilter(field_name='create_time',
                            lookup_expr='gte', label='开始日期')
    end_time = DateFilter(field_name='create_time',
                          lookup_expr='lt', label='结束日期')

    class Meta:
        model = DictType
        fields = ['type', 'start_time', 'end_time']


class DictDataFilter(FilterSet):
    start_time = DateFilter(field_name='create_time',
                            lookup_expr='gte', label='开始日期')
    end_time = DateFilter(field_name='create_time',
                          lookup_expr='lt', label='结束日期')

    class Meta:
        model = DictData
        fields = ['type', 'start_time', 'end_time']
