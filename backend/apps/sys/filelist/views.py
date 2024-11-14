# -*- coding: utf-8 -*-

from apps.sys.models import FileList
from apps.sys.filelist.serializers import FileSerializer
from core.viewset import CustomModelViewSet
from rest_framework.decorators import action
from django.http import FileResponse
from .filters import *
from pathlib import Path
from application.settings import BASE_DIR


class FileViewSet(CustomModelViewSet):
    """
    文件管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = FileList.objects.all()
    serializer_class = FileSerializer
    filterset_class = FileFilterSet

    @action(detail=False, methods=["POST"])
    def download(self, request, pk=None, *args, **kwargs):
        file_name = request.data.get("file")
        file_path = BASE_DIR.joinpath(Path(file_name).relative_to("/"))
        response = FileResponse(open(file_path, "rb"))
        return response
