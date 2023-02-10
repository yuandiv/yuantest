# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse
from apps.pms.models import Module
from apps.pms.module.serializers import *
from apps.utils.tree_utils import list2tree


class ModuleViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Module.objects.all()
    serializer_class = ModuleSerializer
    create_serializer_class = ModuleCreateUpdateSerializer
    update_serializer_class = ModuleCreateUpdateSerializer
    import_serializer_class = ModuleImportSerializer
    export_serializer_class = ModuleExportSerializer
    import_field_dict = ModuleImportSerializer.import_field_dict
    export_field_label = ModuleExportSerializer.export_field_label

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = self.filter_queryset(
            self.get_queryset())
        serializer = ModuleTreeSelectSerializer(
            queryset, many=True, request=request)
        data = list2tree(serializer.data)
        return JsonResponse(data=data, msg="获取成功")
