from django.contrib.auth import get_user_model
from django_filters.rest_framework import FilterSet, CharFilter


class FieldFilter(FilterSet):
    """自定义字段过滤器"""
    proto_name = CharFilter(method="proto_name_filter")

    def proto_name_filter(self, queryset, name, value):
        """过滤协议名称为value的所有字段"""
        return queryset.filter(protocol__name__in=[value])
