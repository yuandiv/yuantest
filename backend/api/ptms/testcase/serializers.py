# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.ptms.models import TestCase,ProtocolField,ProtocolType
from api.ptms.protocol.serializers import ProtocolFieldSerializer
from rest_framework import serializers, status


class TestCaseSerializer(CustomModelSerializer):
    """
    测试用例-序列化器
    """
    fieldName = serializers.CharField(source='field.name')
    protocolName = serializers.CharField(source='field.protocol.name')

    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]

class TestCaseCreateUpdateSerializer(CustomModelSerializer):
    """
    测试用例-序列化器
    """
    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]
    
class TestCaseImportSerializer(CustomModelSerializer):
    """
    字段导入序列化器
    """
    def save(self, *args, **kwargs):
        data = super().save(*args, **kwargs)
        data.number = self.initial_data.get('number', None)
        data.field = self.initial_data.get('field', None)
        data.pcap = self.initial_data.get('pcap', None)
        data.rule = self.initial_data.get('rule', None)
        data.expect = self.initial_data.get('expect', None)
        data.remark = self.initial_data.get('remark', None)
        data.save()
        return data

    def run_validation(self, data={}):
        # 把excel 数据进行格式转换
        if type(data) is dict:
            protocol = ProtocolType.objects.filter(name=data['protocolName']).values_list('id', flat=True)[0]
            data['field'] = ProtocolField.objects.filter(protocol=protocol).filter(name=data['fieldName']).first()
        return super().run_validation(data)

    class Meta:
        model = TestCase
        exclude = ('number', 'field', 'pcap', 'rule', 'expect', 'remark')

class TestCaseExportSerializer(CustomModelSerializer):
    """
    字段导出序列化器
    """
    fieldName = serializers.CharField(source='field.name')
    protocolName = serializers.CharField(source='field.protocol.name')

    class Meta:
        model = TestCase
        fields = ('number', 'protocolName', 'fieldName', 'pcap', 'rule', 'expect','remark')