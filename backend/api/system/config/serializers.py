# -*- coding: utf-8 -*-

import django_filters
from rest_framework import serializers, status
from django_filters.rest_framework import BooleanFilter
from api.utils.serializers import CustomModelSerializer
from api.utils.validator import CustomValidationError
from api.system.models import Config


class ConfigCreateSerializer(CustomModelSerializer):
    """
    系统配置-新增时使用-序列化器
    """
    form_item_type_label = serializers.CharField(source='get_form_item_type_display', read_only=True)

    class Meta:
        model = Config
        fields = "__all__"
        read_only_fields = ["id"]


    def validate_key(self, value):
        """
        验证key是否允许重复
        parent为空时不允许重复,反之允许
        """
        instance = Config.objects.filter(key=value,parent__isnull=True).exists()
        if instance:
            raise CustomValidationError('已存在相同变量名')
        return value

class ConfigSerializer(CustomModelSerializer):
    """
    系统配置-序列化器
    """
    form_item_type_label = serializers.CharField(source='get_form_item_type_display', read_only=True)

    class Meta:
        model = Config
        fields = "__all__"
        read_only_fields = ["id"]


class ConfigChinldernSerializer(CustomModelSerializer):
    """
    系统配置子级-序列化器
    """
    chinldern = serializers.SerializerMethodField()
    form_item_type_label = serializers.CharField(source='get_form_item_type_display', read_only=True)

    def get_chinldern(self, instance):
        queryset = Config.objects.filter(parent=instance)
        if queryset:
            serializer = ConfigSerializer(queryset, many=True)
            return serializer.data
        return None

    class Meta:
        model = Config
        fields = "__all__"
        read_only_fields = ["id"]


class ConfigListSerializer(CustomModelSerializer):
    """
    系统配置下模块的保存-序列化器
    """

    def update(self, instance, validated_data):
        instance_mapping = {obj.id: obj for obj in instance}
        data_mapping = {item['id']: item for item in validated_data}
        for obj_id, data in data_mapping.items():
            instance_obj = instance_mapping.get(obj_id, None)
            if instance_obj is None:
                return Config.objects.create(**data)
            else:
                return instance_obj.objects.update(**data)

    class Meta:
        model = Config
        fields = "__all__"
        read_only_fields = ["id"]


class ConfigSaveSerializer(serializers.Serializer):
    class Meta:
        read_only_fields = ["id"]
        list_serializer_class = ConfigListSerializer


class ConfigFilter(django_filters.rest_framework.FilterSet):
    """
    过滤器
    """
    parent__isnull = BooleanFilter(field_name='parent', lookup_expr="isnull")

    class Meta:
        model = Config
        fields = ['id', 'parent', 'status', 'parent__isnull']
