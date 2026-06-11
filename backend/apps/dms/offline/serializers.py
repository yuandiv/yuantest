# -*- coding: utf-8 -*-

from core.serializers import CustomModelSerializer
from rest_framework import serializers
from .models import OfflineDocument
from apps.dms.models import DocumentFolder


class OfflineDocumentSerializer(CustomModelSerializer):
    file = serializers.SerializerMethodField(read_only=True)
    folder_name = serializers.CharField(source='folder.name', read_only=True, default=None)

    def get_file(self, instance):
        return "/media/" + str(instance.file)

    class Meta:
        model = OfflineDocument
        fields = "__all__"

    def create(self, validated_data):
        validated_data["name"] = self.initial_data.get("file").name
        validated_data["file"] = self.initial_data.get("file")
        validated_data["size"] = self.initial_data.get("file").size
        return super().create(validated_data)


class OfflineDocumentFolderSerializer(CustomModelSerializer):
    """离线文档目录-序列化器"""

    children = serializers.SerializerMethodField(read_only=True)

    class Meta:
        model = DocumentFolder
        fields = "__all__"
        read_only_fields = ["id"]

    def get_children(self, obj):
        children = obj.children.filter(folder_type='offline')
        if children.exists():
            return OfflineDocumentFolderSerializer(children, many=True, request=self.request).data
        return []
