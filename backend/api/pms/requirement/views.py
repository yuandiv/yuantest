# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.pms.models import Requirement
from api.pms.requirement.serializers import *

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

