# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.ptms.models import TestCase,ProtocolField
from api.ptms.protocol.serializers import ProtocolFieldSerializer
from rest_framework import serializers, status


class TestCaseSerializer(CustomModelSerializer):
    """
    测试用例-序列化器
    """
    field_id = serializers.IntegerField()
    field = serializers.SerializerMethodField(read_only=True)

    def get_field(self,instance):
        queryset = ProtocolField.objects.filter(id=instance.field.id)
        serializer = ProtocolFieldSerializer(queryset, many=True, request=self.request)
        return serializer.data[0]
    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]


class TestCaseSerializer(CustomModelSerializer):
    """
    测试用例-序列化器
    """
    field_id = serializers.IntegerField()
    field = serializers.SerializerMethodField(read_only=True)

    def get_field(self,instance):
        queryset = ProtocolField.objects.filter(id=instance.field.id)
        serializer = ProtocolFieldSerializer(queryset, many=True, request=self.request)
        return serializer.data[0]
    class Meta:
        model = TestCase
        fields = "__all__"
        read_only_fields = ["id"]
    