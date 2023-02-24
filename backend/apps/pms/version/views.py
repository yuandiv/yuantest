# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.pms.models import Version
from utils.formatter import list2tree
from apps.pms.version.serializers import *
from apps.pms.version.resources import VersionResouces


class VersionViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Version.objects.all()
    serializer_class = VersionSerializer
    import_export_resources = VersionResouces
    import_serializer_class = VersionImportSerializer
    export_serializer_class = VersionExportSerializer
    import_field_dict = VersionImportSerializer.import_field_dict
    export_field_label = VersionExportSerializer.export_field_label

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = self.filter_queryset(
            self.get_queryset())
        serializer = VersionTreeSelectSerializer(
            queryset, many=True, request=request)
        data = list2tree(serializer.data)
        return JsonResponse(data=data, msg="获取成功")
