# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.pms.models import Module
from api.tms.models import TestCase
from api.stms.models import ProtocolType
from api.tms.testcase.serializers import TestCaseTreeSelectSerializer
from api.stms.protocol.serializers import ProtocolTypeTreeSelectSerializer


class ModuleSerializer(CustomModelSerializer):
    """
    产品模块-查询序列化器
    """
    product_name = serializers.CharField(source="product.name", read_only=True)
    version_name = serializers.CharField(source="version.name", read_only=True)
    owner_name = serializers.CharField(source="owner.username", read_only=True)
    parent_name = serializers.CharField(source="parent.name", read_only=True)

    class Meta:
        model = Module
        fields = "__all__"
        read_only_fields = ["id"]


class ModuleCreateUpdateSerializer(CustomModelSerializer):
    """
    产品模块-新增修改序列化器
    """
    class Meta:
        model = Module
        fields = "__all__"
        read_only_fields = ["id"]


class ModuleTreeSelectSerializer(CustomModelSerializer):
    """
    产品模块-树型菜单表的序列化器
    """
    label = serializers.CharField(source='name')
    type = serializers.SerializerMethodField(read_only=True)
    children = serializers.SerializerMethodField(read_only=True)

    def get_type(self, instance):
        return instance._meta.object_name

    def get_children(self, instance):
        child = []
        showproto = True if (self.request.query_params.get(
            'showcase') == 'true') else False
        showcase = True if (self.request.query_params.get(
            'showproto') == 'true') else False
        tc_qs = TestCase.objects.filter(module=instance.id)
        pt_qs = ProtocolType.objects.filter(module=instance.id)
        tcs = TestCaseTreeSelectSerializer(
            tc_qs, many=True, request=self.request).data
        pts = ProtocolTypeTreeSelectSerializer(
            pt_qs, many=True, request=self.request).data
        if (showproto):
            child = tcs
        if (showcase):
            child = pts
        return child

    class Meta:
        model = Module
        fields = ('id', 'label', 'type', 'parent', 'children')
        read_only_fields = ["id"]
