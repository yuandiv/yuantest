from django_filters.rest_framework import FilterSet
from django_filters.filters import *
from .models import *


class ProtocolTypeFilter(FilterSet):
    start_time = DateFilter(field_name='create_time',
                            lookup_expr='gte', label='开始日期')
    end_time = DateFilter(field_name='create_time',
                          lookup_expr='lt', label='结束日期')

    class Meta:
        model = ProtocolType
        fields = ['start_time', 'end_time']


class ProtocolFieldFilter(FilterSet):
    start_time = DateFilter(field_name='create_time',
                            lookup_expr='gte', label='开始日期')
    end_time = DateFilter(field_name='create_time',
                          lookup_expr='lt', label='结束日期')

    class Meta:
        model = ProtocolField
        fields = ['start_time', 'end_time']
