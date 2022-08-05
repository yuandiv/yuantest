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

class ProtocolTypeImportSerializer(CustomModelSerializer):
    """
    协议表导入序列化器
    """
    def save(self, *args, **kwargs):
        data = super().save(*args, **kwargs)
        data.name = self.initial_data.get('name', None)
        data.type = self.initial_data.get('type', None)
        data.desc = self.initial_data.get('desc', None)
        data.status = self.initial_data.get('status', None)
        data.remark = self.initial_data.get('remark', None)
        data.save()
        return data

    def run_validation(self, data={}):
        # 把excel 数据进行格式转换
        return super().run_validation(data)

    class Meta:
        model = ProtocolType
        exclude = ('name', 'type', 'desc', 'status', 'remark')

class ProtocolTypeExportSerializer(CustomModelSerializer):
    """
    协议表导出序列化器
    """
    class Meta:
        model = ProtocolType
        fields = ('name', 'type', 'desc', 'status', 'remark')