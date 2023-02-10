# -*- coding: utf-8 -*-

from django.db.models import Q
from apps.utils.viewset import CustomModelViewSet
from apps.utils.json_response import JsonResponse
from apps.utils.models import get_all_models_objects
from apps.system.config.serializers import *
from apps.system.models import Config


class ConfigViewSet(CustomModelViewSet):
    """
    系统配置接口
    list:查询
    create:新增
    update:修改
    retrieve:详情
    destroy:删除
    """
    queryset = Config.objects.all()
    serializer_class = ConfigSerializer
