# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.pms.models import Requirement
from apps.pms.requirement.serializers import *
from apps.pms.requirement.resources import *
from apps.pms.requirement.filters import *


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
    list_serializer_class = ListRequirementSerializer
    filter_class = RequirementFilter
    import_resources = RequirementResouces
    export_resources = RequirementResouces

    @action(methods=["PUT"], detail=True, permission_classes=[])
    def change_status(self, request, *args, **kwargs):
        """修改状态"""
        instance = Requirement.objects.filter(id=kwargs.get("pk")).first()
        if instance:
            instance.status = request.data["status"]
            instance.save()
            return JsonResponse(data={"status": instance.status}, msg="修改成功")
        else:
            return JsonResponse(msg="修改失败")
