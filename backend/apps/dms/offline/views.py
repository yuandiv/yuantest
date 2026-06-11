# -*- coding: utf-8 -*-

from pathlib import Path
from application.settings import BASE_DIR
from core.viewset import CustomModelViewSet
from rest_framework.decorators import action
from rest_framework import permissions
from django.http import FileResponse
from .models import OfflineDocument
from .serializers import OfflineDocumentSerializer, OfflineDocumentFolderSerializer
from .filters import OfflineDocumentFilterSet
from apps.dms.models import DocumentFolder
from core.response import JsonResponse


class OfflineDocumentViewSet(CustomModelViewSet):
    """
    离线文件接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = OfflineDocument.objects.all()
    serializer_class = OfflineDocumentSerializer
    filterset_class = OfflineDocumentFilterSet

    @action(detail=False, methods=["POST"])
    def download(self, request, pk=None, *args, **kwargs):
        file_name = request.data.get("file")
        file_path = BASE_DIR.joinpath(Path(file_name).relative_to("/"))
        response = FileResponse(open(file_path, "rb"))
        return response

    @action(detail=True, methods=["post"])
    def parse(self, request, pk=None):
        """触发文件内容提取"""
        from apps.dms.tasks import parse_offline_document
        instance = self.get_object()
        parse_offline_document.delay(str(instance.id))
        return JsonResponse(msg="解析任务已提交")


class OfflineDocumentFolderViewSet(CustomModelViewSet):
    """离线文档目录接口"""

    queryset = DocumentFolder.objects.filter(folder_type='offline')
    serializer_class = OfflineDocumentFolderSerializer
    permission_classes = [permissions.IsAuthenticated]

    @action(detail=False, methods=["get"])
    def tree(self, request):
        """获取目录树"""
        roots = DocumentFolder.objects.filter(folder_type='offline', parent__isnull=True)
        serializer = OfflineDocumentFolderSerializer(roots, many=True, request=request)
        return JsonResponse(data=serializer.data, msg="获取成功")
