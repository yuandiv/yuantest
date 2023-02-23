# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from utils.viewset import CustomModelViewSet
from utils.json_response import JsonResponse
from apps.pms.models import Module
from apps.pms.module.serializers import *
from utils.tree_utils import list2tree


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

    @action(methods=['GET'], detail=False, permission_classes=[])
    def history(self, request, *args, **kwargs):
        m = Module.objects.get(id=request.query_params['id'])
        queryset = m.history.all().reverse()
        data = ModuleSerializer(
            queryset, many=True, request=self.request).data
        return JsonResponse(data=data, msg="获取成功")
