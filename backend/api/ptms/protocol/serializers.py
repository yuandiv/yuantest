# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.ptms.models import ProtocolType,ProtocolField,TestCase
from rest_framework import serializers

class ProtocolTypeSerializer(CustomModelSerializer):
    """
    网络协议-序列化器
    """
    fieldCount = serializers.SerializerMethodField(read_only=True)
    
    def get_fieldCount(self,instance):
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

class ProtocolFieldSerializer(CustomModelSerializer):
    """
    网络协议字段-序列化器
    """
    caseCount = serializers.SerializerMethodField(read_only=True)
    
    def get_caseCount(self,instance):
        return len(TestCase.objects.filter(field=instance.id))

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
    class Meta:
        model = ProtocolField
        fields = ('id','label')
        read_only_fields = ["id"]
    
class ProtocolTreeSelectSerializer(CustomModelSerializer):
    """
    树型协议字段表的序列化器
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
    协议导入序列化器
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

class ProtocolFieldImportSerializer(CustomModelSerializer):
    """
    字段导入序列化器
    """
    def save(self, *args, **kwargs):
        data = super().save(*args, **kwargs)
        data.name = self.initial_data.get('name', None)
        data.sdx = self.initial_data.get('sdx', None)
        data.type = self.initial_data.get('type', None)
        data.length = self.initial_data.get('length', None)
        data.desc = self.initial_data.get('desc', None)
        data.tshark = self.initial_data.get('tshark', None)
        data.isjx = self.initial_data.get('isjx', None)
        data.istl = self.initial_data.get('istl', None)
        data.issx = self.initial_data.get('issx', None)
        data.remark = self.initial_data.get('remark', None)
        data.save()
        return data

    def run_validation(self, data={}):
        # 把excel 数据进行格式转换
        if type(data) is dict:
            data['length'] = data['length'] if data['length']!="" else None
            data['protocol'] = ProtocolType.objects.filter(name=data['protocol']).values_list('id', flat=True)[0]
        return super().run_validation(data)

    class Meta:
        model = ProtocolField
        exclude = ('name', 'sdx', 'type', 'length', 'desc', 'tshark', 'demo', 'isjx', 'istl', 'issx', 'remark')

class ProtocolFieldExportSerializer(CustomModelSerializer):
    """
    字段导出序列化器
    """
    class Meta:
        model = ProtocolField
        fields = ('name', 'type', 'desc', 'status', 'remark')