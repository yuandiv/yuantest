# -*- coding: utf-8 -*-

from api.stms.protocol.serializers import *
from api.stms.models import ProtocolType, ProtocolField, ProtocolCase
from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.stms.protocol.filter import FieldFilter


class ProtocolTypeViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = ProtocolType.objects.all()
    serializer_class = ProtocolTypeSerializer
    create_serializer_class = ProtocolTypeCreateUpdateSerializer
    update_serializer_class = ProtocolTypeCreateUpdateSerializer
    import_field_dict = {'name': '协议名称', 'type': '协议类型',
                         'desc': '协议描述', 'status': '状态', 'remark': '备注'}
    import_serializer_class = ProtocolTypeImportSerializer
    export_field_label = ['协议名称', '协议类型', '协议描述', '状态', '备注']
    export_serializer_class = ProtocolTypeExportSerializer


class ProtocolFieldViewSet(CustomModelViewSet):
    """
    协议字段管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = ProtocolField.objects.all()
    serializer_class = ProtocolFieldSerializer
    create_serializer_class = ProtocolFieldCreateUpdateSerializer
    update_serializer_class = ProtocolFieldCreateUpdateSerializer
    import_field_dict = {'protocol': '协议名称', 'name': '字段名称', 'sdx': 'SDX别名', 'type': '字段类型', 'length': '字段长度',
                         'desc': '字段描述', 'tshark': '过滤条件', 'demo': '字段示例', 'isjx': '是否解析', 'istl': '是否通联', 'issx': '是否筛选', 'remark': '备注'}
    import_serializer_class = ProtocolFieldImportSerializer
    export_field_label = ['协议名称', '字段名称', 'SDX别名', '字段类型', '字段长度',
                          '字段描述', '过滤条件', '字段示例', '是否解析', '是否通联', '是否筛选', '备注']
    export_serializer_class = ProtocolFieldExportSerializer
    filter_class = FieldFilter


class ProtocolCaseViewSet(CustomModelViewSet):
    """
    协议字段管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = ProtocolCase.objects.all()
    serializer_class = ProtocolCaseSerializer
    create_serializer_class = ProtocolCaseCreateUpdateSerializer
    update_serializer_class = ProtocolCaseCreateUpdateSerializer
    # create_serializer_class = ProtocolFieldCreateUpdateSerializer
    # update_serializer_class = ProtocolFieldCreateUpdateSerializer
    # import_field_dict = {'protocol': '协议名称', 'name': '字段名称', 'sdx': 'SDX别名', 'type': '字段类型', 'length': '字段长度',
    #                      'desc': '字段描述', 'tshark': '过滤条件', 'demo': '字段示例', 'isjx': '是否解析', 'istl': '是否通联', 'issx': '是否筛选', 'remark': '备注'}
    # import_serializer_class = ProtocolFieldImportSerializer
    # export_field_label = ['协议名称', '字段名称', 'SDX别名', '字段类型', '字段长度',
    #                       '字段描述', '过滤条件', '字段示例', '是否解析', '是否通联', '是否筛选', '备注']
    # export_serializer_class = ProtocolFieldExportSerializer
    # filter_class = FieldFilter
