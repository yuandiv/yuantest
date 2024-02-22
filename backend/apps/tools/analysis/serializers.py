# -*- coding: utf-8 -*-

from rest_framework import serializers
from apps.tools.models import AnalysisJob, AnalysisFile, AnalysisInfo
from core.serializers import CustomModelSerializer


class AnalysisJobSerializer(CustomModelSerializer):

    class Meta:
        model = AnalysisJob
        fields = "__all__"


class AnalysisFileSerializer(CustomModelSerializer):

    url = serializers.SerializerMethodField(read_only=True)

    def get_url(self, instance):
        return 'media/'+str(instance.url)

    class Meta:
        model = AnalysisFile
        fields = "__all__"

    def create(self, validated_data):
        validated_data['job_id'] = self.request.query_params.get('job')
        validated_data['name'] = str(self.initial_data.get('file'))
        validated_data['url'] = self.initial_data.get('file')
        validated_data['size'] = self.initial_data.get('file').size
        return super().create(validated_data)


class AnalysisInfoSerializer(CustomModelSerializer):
    class Meta:
        model = AnalysisInfo
        fields = "__all__"
