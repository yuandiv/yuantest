# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from apps.tms.models import Bug
from apps.tms.bug.serializers import *
from apps.tms.bug.resources import *
from apps.tms.bug.filters import *


class BugViewSet(CustomModelViewSet):
    """
    缺陷管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = Bug.objects.all()
    serializer_class = BugSerializer
    filterset_class = BugFilterSet
    import_resources = BugResources
    export_resources = BugResources
