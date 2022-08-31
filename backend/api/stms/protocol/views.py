# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.ptms.models import Protocol, PField
from api.ptms.protocol.serializers import *


class ProtocolViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Protocol.objects.all()
    serializer_class = ProtocolSerializer
    create_serializer_class = ProtocolCreateUpdateSerializer
    update_serializer_class = ProtocolCreateUpdateSerializer
    import_field_dict = {'name': '协议名称', 'type': '协议类型',
                         'desc': '协议描述', 'status': '状态', 'remark': '备注'}
    import_serializer_class = ProtocolImportSerializer
    export_field_label = ['协议名称', '协议类型', '协议描述', '状态', '备注']
    export_serializer_class = ProtocolExportSerializer

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = Protocol.objects.all()
        serializer = ProtocolTreeSelectSerializer(
            queryset, many=True, request=request)
        data = serializer.data
        return JsonResponse(data=data, msg="获取成功")


class PFieldViewSet(CustomModelViewSet):
    """
    协议字段管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = PField.objects.all()
    serializer_class = PFieldSerializer
    create_serializer_class=PFieldCreateUpdateSerializer
    update_serializer_class=PFieldCreateUpdateSerializer
    import_field_dict = {'protocol': '协议名称', 'name': '字段名称', 'sdx': 'SDX别名', 'type': '字段类型', 'length': '字段长度',
                         'desc': '字段描述', 'tshark': '过滤条件', 'demo': '字段示例', 'isjx': '是否解析', 'istl': '是否通联', 'issx': '是否筛选', 'remark': '备注'}
    import_serializer_class = PFieldImportSerializer
    export_field_label = ['协议名称', '字段名称', 'SDX别名', '字段类型', '字段长度',
                          '字段描述', '过滤条件', '字段示例', '是否解析', '是否通联', '是否筛选', '备注']
    export_serializer_class = PFieldExportSerializer

