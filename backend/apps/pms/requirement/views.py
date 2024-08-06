# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from .models import Requirement
from .serializers import *
from .resources import *
from .filters import *
from .permission import RequirementPermission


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
    permission_classes = [RequirementPermission]
