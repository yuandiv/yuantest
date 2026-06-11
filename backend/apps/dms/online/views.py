# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from rest_framework import permissions
from rest_framework.decorators import action
from django.db.models import Q
from .models import OnlineDocument
from .serializers import *
from .resources import *
from .filters import *
from apps.dms.models import DocumentFolder
from core.response import JsonResponse


class IsOwnerOrReadOnly(permissions.BasePermission):
    def has_object_permission(self, request, view, obj):
        if request.method in permissions.SAFE_METHODS:
            return True
        return obj.user == request.user


class OnlineDocumentViewSet(CustomModelViewSet):
    """
    在线文档接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = OnlineDocument.objects.all()
    serializer_class = OnlineDocumentSerializer
    filterset_class = OnlineDocumentFilterSet
    import_resources = OnlineDocumentResouces
    export_resources = OnlineDocumentResouces
    permission_classes = [permissions.IsAuthenticated, IsOwnerOrReadOnly]

    @action(detail=True, methods=["post"])
    def publish(self, request, pk=None):
        """发布文档"""
        instance = self.get_object()
        instance.status = "published"
        instance.save(update_fields=["status", "update_time"])
        return JsonResponse(data={"id": instance.id, "status": instance.status}, msg="发布成功")

    @action(detail=True, methods=["post"])
    def submit_review(self, request, pk=None):
        """提交审核"""
        instance = self.get_object()
        instance.status = "reviewing"
        instance.save(update_fields=["status", "update_time"])
        return JsonResponse(data={"id": instance.id, "status": instance.status}, msg="已提交审核")

    @action(detail=True, methods=["post"])
    def archive(self, request, pk=None):
        """归档文档"""
        instance = self.get_object()
        instance.status = "archived"
        instance.save(update_fields=["status", "update_time"])
        return JsonResponse(data={"id": instance.id, "status": instance.status}, msg="归档成功")

    @action(detail=False, methods=["get"])
    def search(self, request):
        """全文搜索（标题+内容）"""
        keyword = request.query_params.get("keyword", "")
        if not keyword:
            return JsonResponse(data=[], msg="请提供搜索关键词")
        queryset = self.get_queryset().filter(
            Q(title__contains=keyword) | Q(content__contains=keyword)
        )
        page = self.paginate_queryset(queryset)
        if page:
            serializer = self.get_serializer(page, many=True, request=request)
            return self.get_paginated_response(serializer.data)
        serializer = self.get_serializer(queryset, many=True, request=request)
        return JsonResponse(data=serializer.data, msg="搜索成功")


class DocumentFolderViewSet(CustomModelViewSet):
    """
    在线文档目录接口
    """

    queryset = DocumentFolder.objects.filter(folder_type='online')
    serializer_class = DocumentFolderSerializer
    permission_classes = [permissions.IsAuthenticated]

    @action(detail=False, methods=["get"])
    def tree(self, request):
        """获取目录树"""
        roots = DocumentFolder.objects.filter(folder_type='online', parent__isnull=True)
        serializer = DocumentFolderSerializer(roots, many=True, request=request)
        return JsonResponse(data=serializer.data, msg="获取成功")
