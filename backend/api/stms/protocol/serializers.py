# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.stms.models import ProtocolType, ProtocolField
from api.tms.models import TestLog, TestCase
from api.tms.testcase.serializers import TestCaseTreeSelectSerializer
from rest_framework import serializers


class ProtocolTypeSerializer(CustomModelSerializer):
    """
    网络协议-序列化器
    """
    module_name = serializers.CharField(source="module.name", read_only=True)
    field_count = serializers.SerializerMethodField(read_only=True)

    def get_field_count(self, instance):
        return len(ProtocolField.objects.filter(protocol=instance.id))

    class Meta:
        model = ProtocolType
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolTypeCreateUpdateSerializer(CustomModelSerializer):
    """
    网络协议新增修改-序列化器
    """
    class Meta:
        model = ProtocolType
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolTypeTreeSelectSerializer(CustomModelSerializer):
    """
    树型协议字段表的序列化器
    """
    label = serializers.CharField(source='name')
    type = serializers.SerializerMethodField(read_only=True)
    children = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return instance._meta.object_name

    def get_children(self, instance):
        queryset = ProtocolField.objects.filter(protocol=instance.id)
        return ProtocolFieldTreeSelectSerializer(queryset, many=True, request=self.request).data

    class Meta:
        model = ProtocolType
        fields = ('id', 'label', 'type', 'children')
        read_only_fields = ["id"]


class ProtocolTypeImportSerializer(CustomModelSerializer):
    """
    协议导入序列化器
    """

    def save(self, *args, **kwargs):
        return super().save(*args, **kwargs)

    def run_validation(self, data={}):
        # 把excel 数据进行格式转换
        return super().run_validation(data)

    class Meta:
        model = ProtocolType
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolTypeExportSerializer(CustomModelSerializer):
    """
    协议表导出序列化器
    """
    class Meta:
        model = ProtocolType
        fields = ('name', 'type', 'desc', 'status', 'remark')


class ProtocolFieldSerializer(CustomModelSerializer):
    """
    网络协议字段-序列化器
    """
    case_count = serializers.SerializerMethodField(read_only=True)

    def get_case_count(self, instance):
        return len(TestLog.objects.filter(id=instance.id))

    class Meta:
        model = ProtocolField
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolFieldCreateUpdateSerializer(CustomModelSerializer):
    """
    网络协议字段-序列化器
    """
    class Meta:
        model = ProtocolField
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolFieldTreeSelectSerializer(CustomModelSerializer):
    """
    网络协议字段-序列化器
    """
    label = serializers.CharField(source='name')
    type = serializers.SerializerMethodField(read_only=True)
    children = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return instance._meta.object_name

    def get_children(self, instance):
        queryset = TestCase.objects.filter(field=instance.id)
        return TestCaseTreeSelectSerializer(queryset, many=True, request=self.request).data

    class Meta:
        model = ProtocolField
        fields = ('id', 'label', 'type', 'children')
        read_only_fields = ["id"]


class ProtocolFieldImportSerializer(CustomModelSerializer):
    """
    字段导入序列化器
    """

    def save(self, *args, **kwargs):
        return super().save(*args, **kwargs)

    def run_validation(self, data={}):
        # 把excel 数据进行格式转换
        if type(data) is dict:
            data['length'] = data['length'] if data['length'] != "" else None
            data['protocol'] = ProtocolType.objects.filter(
                name=data['protocol']).values_list('id', flat=True)[0]
        return super().run_validation(data)

    class Meta:
        model = ProtocolField
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolFieldExportSerializer(CustomModelSerializer):
    """
    字段导出序列化器
    """
    protoName = serializers.CharField(source='protocol.name')

    class Meta:
        model = ProtocolField
        fields = ('protoName', 'name', 'sdx', 'type', 'length', 'desc',
                  'tshark', 'demo', 'isjx', 'istl', 'issx', 'remark')
