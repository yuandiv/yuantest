# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.ptms.models import ProtocolType,ProtocolField
from rest_framework import serializers, status


class ProtocolTypeSerializer(CustomModelSerializer):
    """
    网络协议-序列化器
    """
    class Meta:
        model = ProtocolType
        fields = "__all__"
        read_only_fields = ["id"]

class ProtocolFieldSerializer(CustomModelSerializer):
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
    class Meta:
        model = ProtocolField
        fields = ('id','label')
        read_only_fields = ["id"]
    
class ProtocolTreeSelectSerializer(CustomModelSerializer):
    """
    树型字段表的序列化器
    """
    children = serializers.SerializerMethodField(read_only=True)
    label = serializers.CharField(source='name')

    def get_children(self,instance):
        queryset = ProtocolField.objects.filter(protocol=instance.id)
        return ProtocolFieldTreeSelectSerializer(queryset, many=True, request=self.request).data

    class Meta:
        model = ProtocolType
        fields =('id','label','children')
        read_only_fields = ["id"]