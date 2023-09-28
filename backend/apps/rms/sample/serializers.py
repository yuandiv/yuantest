# -*- coding: utf-8 -*-

from rest_framework import serializers
from apps.rms.models import Sample
from core.serializers import CustomModelSerializer


class SampleSerializer(CustomModelSerializer):

    class Meta:
        model = Sample
        fields = "__all__"
