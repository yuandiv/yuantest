# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.stms.models import PFTestLog, ProtocolField, Protocol
from rest_framework import serializers


class TestCaseSerializer(CustomModelSerializer):
    """
    测试用例-序列化器
    """
    fieldName = serializers.CharField(source='field.name')
    protoName = serializers.CharField(source='field.protocol.name')

    class Meta:
        model = PFTestLog
        fields = "__all__"
        read_only_fields = ["id"]


class TestCaseCreateUpdateSerializer(CustomModelSerializer):
    """
    测试用例-序列化器
    """
    class Meta:
        model = PFTestLog
        fields = "__all__"
        read_only_fields = ["id"]


class TestCaseImportSerializer(CustomModelSerializer):
    """
    字段导入序列化器
    """

    def save(self, *args, **kwargs):
        return super().save(*args, **kwargs)

    def run_validation(self, data={}):
        # 把excel 数据进行格式转换
        if type(data) is dict:
            protocol = Protocol.objects.filter(
                name=data['protoName']).values_list('id', flat=True)[0]
            data['field'] = ProtocolField.objects.filter(
                protocol=protocol).filter(name=data['fieldName']).first().id
        return super().run_validation(data)

    class Meta:
        model = PFTestLog
        fields = "__all__"
        read_only_fields = ["id"]


class TestCaseExportSerializer(CustomModelSerializer):
    """
    字段导出序列化器
    """
    fieldName = serializers.CharField(source='field.name')
    protoName = serializers.CharField(source='field.protocol.name')

    class Meta:
        model = PFTestLog
        fields = ('number', 'protoName', 'fieldName',
                  'pcap', 'rule', 'expect', 'remark')
