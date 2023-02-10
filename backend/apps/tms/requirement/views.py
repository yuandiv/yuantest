# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse
from apps.tms.models import Requirement
from apps.tms.requirement.serializers import *


class RequirementViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Requirement.objects.all()
    serializer_class = RequirementSerializer
    create_serializer_class = RequirementCreateUpdateSerializer
    update_serializer_class = RequirementCreateUpdateSerializer
    import_serializer_class = RequirementImportSerializer
    export_serializer_class = RequirementExportSerializer
    import_field_dict = RequirementImportSerializer.import_field_dict
    export_field_label = RequirementExportSerializer.export_field_label

    @action(methods=['PUT'], detail=True, permission_classes=[])
    def change_status(self, request, *args, **kwargs):
        """修改状态"""
        instance = Requirement.objects.filter(id=kwargs.get('pk')).first()
        if instance:
            instance.status = request.data['status']
            instance.save()
            return JsonResponse(data={'status': instance.status}, msg="修改成功")
        else:
            return JsonResponse(msg="修改失败")
