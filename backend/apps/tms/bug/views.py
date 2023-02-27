# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.tms.models import Bug
from apps.tms.bug.serializers import *
from apps.tms.bug.resources import *


class BugViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Bug.objects.all()
    serializer_class = BugSerializer
    import_export_resources = BugResouces
    # import_serializer_class = BugImportSerializer
    # export_serializer_class = BugExportSerializer
    # import_field_dict = BugImportSerializer.import_field_dict
    # export_field_label = BugExportSerializer.export_field_label
