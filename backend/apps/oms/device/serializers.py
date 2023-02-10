# -*- coding: utf-8 -*-

from apps.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from apps.oms.models import Device


class DeviceSerializer(CustomModelSerializer):
    """
    执行日志-序列化器
    """

    class Meta:
        model = Device
        fields = "__all__"
        read_only_fields = ["id"]


class DeviceImportSerializer(CustomModelSerializer):
    """
    字段导入序列化器
    """

    import_field_dict = {'protocol': '协议名称', 'name': '字段名称', 'sdx': 'SDX别名', 'type': '字段类型', 'length': '字段长度',
                         'desc': '字段描述', 'tshark': '过滤条件', 'demo': '字段示例', 'isjx': '是否解析', 'istl': '是否通联', 'issx': '是否筛选', 'remark': '备注'}

    def run_validation(self, data={}):
        # 把excel 数据进行格式转换
        if type(data) is dict:
            pass
        return super().run_validation(data)

    class Meta:
        model = Device
        fields = "__all__"
        read_only_fields = ["id"]


class DeviceExportSerializer(CustomModelSerializer):
    """
    字段导出序列化器
    """
    export_field_label = ['协议名称', '字段名称', 'SDX别名', '字段类型', '字段长度',
                          '字段描述', '过滤条件', '字段示例', '是否解析', '是否通联', '是否筛选', '备注']
    protoName = serializers.CharField(source='protocol.name')

    class Meta:
        model = Device
        fields = ('protoName', 'name', 'sdx', 'type', 'length', 'desc',
                  'tshark', 'demo', 'isjx', 'istl', 'issx', 'remark')
