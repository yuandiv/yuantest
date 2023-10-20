# -*- coding: utf-8 -*-

from rest_framework import serializers
from apps.rms.models import SampleData,SampleFile
from core.serializers import CustomModelSerializer


class SampleDataSerializer(CustomModelSerializer):

    class Meta:
        model = SampleData
        fields = "__all__"

class SampleFileSerializer(CustomModelSerializer):

    url = serializers.SerializerMethodField(read_only=True)

    def get_url(self, instance):
        return 'media/'+str(instance.url)

    class Meta:
        model = SampleFile
        fields = "__all__"

    def create(self, validated_data):
        validated_data['sample_id'] = self.request.query_params.get('sample')
        validated_data['name'] = str(self.initial_data.get('file'))
        validated_data['url'] = self.initial_data.get('file')
        validated_data['size'] = self.initial_data.get('file').size
        return super().create(validated_data)

