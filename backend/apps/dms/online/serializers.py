# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from rest_framework import serializers
from .models import OnlineDocument
from apps.dms.models import DocumentFolder


class OnlineDocumentSerializer(CustomModelSerializer):
    """在线文档-序列化器"""

    folder_name = serializers.CharField(source='folder.name', read_only=True, default=None)

    class Meta:
        model = OnlineDocument
        fields = "__all__"
        read_only_fields = ["id"]


class DocumentFolderSerializer(CustomModelSerializer):
    """文档目录-序列化器"""

    children = serializers.SerializerMethodField(read_only=True)
    document_count = serializers.IntegerField(read_only=True, default=0)

    class Meta:
        model = DocumentFolder
        fields = "__all__"
        read_only_fields = ["id"]

    def get_children(self, obj):
        children = obj.children.filter(folder_type='online')
        if children.exists():
            return DocumentFolderSerializer(children, many=True, request=self.request).data
        return []
