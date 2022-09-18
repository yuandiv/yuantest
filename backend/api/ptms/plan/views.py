# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.ptms.models import Plan
from api.ptms.plan.serializers import *

class PlanViewSet(CustomModelViewSet):
    """
    测试计划-视图
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Plan.objects.all()
    serializer_class = PlanSerializer
    create_serializer_class=PlanCreateUpdateSerializer
    update_serializer_class=PlanCreateUpdateSerializer
