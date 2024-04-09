# -*- coding: utf-8 -*-

from rest_framework import serializers
from apps.sys.models import FileList
from core.serializers import CustomModelSerializer


class FileSerializer(CustomModelSerializer):
    url = serializers.SerializerMethodField(read_only=True)

    def get_url(self, instance):
        return '/media/'+str(instance.url)

    class Meta:
        model = FileList
        fields = "__all__"

    def create(self, validated_data):
        validated_data['name'] = self.initial_data.get('file').name
        validated_data['url'] = self.initial_data.get('file')
        validated_data['size'] = self.initial_data.get('file').size
        return super().create(validated_data)
