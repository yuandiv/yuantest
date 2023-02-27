# -*- coding: utf-8 -*-

from rest_framework import serializers, status
from apps.sys.models import DictData
from apps.pms.models import Product, Module
from apps.tms.models import Requirement
from core.serializers import CustomModelSerializer
from core.relations import BaseNameWritableRelatedField, UserNameWritableRelatedField


class RequirementSerializer(CustomModelSerializer):
    """
    产品需求-查询序列化器
    """
    product = BaseNameWritableRelatedField()
    module = BaseNameWritableRelatedField()
    parent = BaseNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    owner = UserNameWritableRelatedField(
        required=False, allow_empty=True, allow_null=True)
    reviewers = UserNameWritableRelatedField(many=True)

    class Meta:
        model = Requirement
        fields = "__all__"
        read_only_fields = ["id"]


# class RequirementImportSerializer(CustomModelSerializer):
#     """
#     产品导入序列化器
#     """
#     import_field_dict = {'name': '需求名称',
#                          'product': '所属产品', 'module': '所属模块', 'owner': '负责人', 'priority': '优先级', 'come_from': '需求来源', 'type': '需求分类', 'desc': '需求描述', 'criteria': '验收标准', 'status': '状态', 'remark': '备注'}

#     def run_validation(self, data={}):
#         if type(data) is dict:
#             data['product'] = Product.objects.filter(
#                 id=data['product']).values_list('id', flat=True)[0]
#             data['module'] = Product.objects.filter(
#                 id=data['module']).values_list('id', flat=True)[0]
#         return super().run_validation(data)

#     class Meta:
#         model = Requirement
#         fields = "__all__"
#         read_only_fields = ["id"]


# class RequirementExportSerializer(CustomModelSerializer):
#     """
#     产品导出序列化器
#     """
#     export_field_label = ['需求名称', '所属产品', '所属模块', '负责人', '优先级',
#                           '需求来源', '需求分类', '需求描述', '验收标准', '状态', '创建人', '创建时间', '备注']

#     product_name = serializers.CharField(source="product.name", read_only=True)
#     module_name = serializers.CharField(source="module.name", read_only=True)
#     owner_name = serializers.CharField(source="owner.username", read_only=True)

#     class Meta:
#         model = Requirement
#         fields = ('name', 'product_name', 'module_name', 'owner_name', 'priority', 'come_from', 'type', 'desc', 'criteria', 'status',
#                   'creator_name', 'create_time', 'remark')
