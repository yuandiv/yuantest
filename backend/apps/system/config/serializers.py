# -*- coding: utf-8 -*-

import django_filters
from rest_framework import serializers, status
from django_filters.rest_framework import BooleanFilter
from apps.utils.serializers import CustomModelSerializer
from apps.utils.validator import CustomValidationError
from apps.system.models import Config


class ConfigSerializer(CustomModelSerializer):
    """
    参数-序列化器
    """
    class Meta:
        model = Config
        fields = "__all__"
        read_only_fields = ["id"]
