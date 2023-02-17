# -*- coding: utf-8 -*-

from utils.serializers import CustomModelSerializer, WritableModelSerializer
from utils.field_util import BaseNameField, UserNameField, IPNameField
from apps.sms.models import ProtocolTest, ProtocolType, ProtocolField
from apps.tms.models import JobLog
from rest_framework import serializers


class ProtocolTestSerializer(WritableModelSerializer):
    """
    网络协议-序列化器
    """
    field = BaseNameField(read_only=True)

    class Meta:
        model = ProtocolTest
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolTestCreateSerializer(CustomModelSerializer):
    """
    网络协议新增修改-序列化器
    """
    class Meta:
        model = ProtocolTest
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolTestImportSerializer(CustomModelSerializer):
    """
    协议导入序列化器
    """

    import_field_dict = {'name': '名称', 'type': '类型',
                         'status': '状态', 'remark': '备注'}

    class Meta:
        model = ProtocolTest
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolTestExportSerializer(CustomModelSerializer):
    """
    协议表导出序列化器
    """
    export_field_label = ['用例编号', '用例名称', '用例类型',
                          '协议字段', '数据包', '规则文件', '期望值', '状态', '创建时间', '备注']

    class Meta:
        model = ProtocolTest
        fields = ('number', 'name', 'type', 'field', 'pcap', 'rule', 'expect',
                  'status', 'create_time', 'remark')


class ProtocolTypeSerializer(WritableModelSerializer):
    """
    网络协议-序列化器
    """
    class Meta:
        model = ProtocolType
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolTypeCreateSerializer(CustomModelSerializer):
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
    children = serializers.SerializerMethodField(read_only=True)

    def get_children(self, instance):
        queryset = ProtocolField.objects.filter(protocol=instance.id)
        return ProtocolFieldTreeSelectSerializer(queryset, many=True, request=self.request).data

    class Meta:
        model = ProtocolType
        fields = ('id', 'name', 'children', 'parent')
        read_only_fields = ["id"]


class ProtocolTypeImportSerializer(CustomModelSerializer):
    """
    协议导入序列化器
    """

    import_field_dict = {'name': '名称', 'type': '类型',
                         'status': '状态', 'remark': '备注'}

    class Meta:
        model = ProtocolType
        fields = "__all__"
        read_only_fields = ["id"]


class ProtocolTypeExportSerializer(CustomModelSerializer):
    """
    协议表导出序列化器
    """
    export_field_label = ['名称', '类型', '状态', '备注']

    class Meta:
        model = ProtocolType
        fields = ('name', 'type',  'status', 'remark')


class ProtocolFieldSerializer(WritableModelSerializer):
    """
    网络协议字段-序列化器
    """
    protocol = BaseNameField(read_only=True)
    case_count = serializers.SerializerMethodField(read_only=True)

    def get_case_count(self, instance):
        return len(JobLog.objects.filter(id=instance.id))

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
    type = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return 'K'

    class Meta:
        model = ProtocolField
        fields = ('id', 'name', 'type')
        read_only_fields = ["id"]


class ProtocolFieldImportSerializer(CustomModelSerializer):
    """
    字段导入序列化器
    """

    import_field_dict = {'protocol': '协议名称', 'name': '字段名称', 'sdx': 'SDX别名', 'type': '字段类型', 'length': '字段长度',
                         'desc': '字段描述', 'tshark': '过滤条件', 'demo': '字段示例', 'isjx': '是否解析', 'istl': '是否通联', 'issx': '是否筛选', 'remark': '备注'}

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
    export_field_label = ['协议名称', '字段名称', 'SDX别名', '字段类型', '字段长度',
                          '字段描述', '过滤条件', '是否解析', '是否通联', '是否筛选', '备注']
    protoName = serializers.CharField(source='protocol.name')

    class Meta:
        model = ProtocolField
        fields = ('protoName', 'name', 'sdx', 'type', 'length', 'desc',
                  'tshark', 'isjx', 'istl', 'issx', 'remark')
