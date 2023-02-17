# -*- coding: utf-8 -*-

from apps.sms.protocol.serializers import *
from utils.json_response import JsonResponse
from utils.tree_utils import list2tree
from apps.sms.models import ProtocolType, ProtocolField
from rest_framework.decorators import action
from utils.viewset import CustomModelViewSet


class ProtocolTestViewSet(CustomModelViewSet):
    """
    协议用例接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = ProtocolTest.objects.all()
    serializer_class = ProtocolTestSerializer
    create_serializer_class = ProtocolTestCreateSerializer
    import_serializer_class = ProtocolTestImportSerializer
    export_serializer_class = ProtocolTestExportSerializer
    import_field_dict = ProtocolTestImportSerializer.import_field_dict
    export_field_label = ProtocolTestExportSerializer.export_field_label


class ProtocolTypeViewSet(CustomModelViewSet):
    """
    协议类型接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = ProtocolType.objects.all()
    serializer_class = ProtocolTypeSerializer
    create_serializer_class = ProtocolTypeCreateSerializer
    import_serializer_class = ProtocolTypeImportSerializer
    export_serializer_class = ProtocolTypeExportSerializer
    import_field_dict = ProtocolTypeImportSerializer.import_field_dict
    export_field_label = ProtocolTypeExportSerializer.export_field_label

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = self.filter_queryset(self.get_queryset())
        serializer = ProtocolTypeTreeSelectSerializer(
            queryset, many=True, request=request)
        data = list2tree(serializer.data)
        return JsonResponse(data=data, msg="获取成功")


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
    import_serializer_class = ProtocolFieldImportSerializer
    export_serializer_class = ProtocolFieldExportSerializer
    import_field_dict = ProtocolFieldImportSerializer.import_field_dict
    export_field_label = ProtocolFieldExportSerializer.export_field_label
