from django_filters.rest_framework import FilterSet
from django_filters.filters import *
from .models import *


class HawkeyeFilter(FilterSet):
    start_time = DateFilter(field_name='create_time',
                            lookup_expr='gte', label='开始日期')
    end_time = DateFilter(field_name='create_time',
                          lookup_expr='lt', label='结束日期')
    device = CharFilter(field_name='device__ip', lookup_expr='icontains')

    class Meta:
        model = Hawkeye
        fields = ['start_time', 'end_time']
