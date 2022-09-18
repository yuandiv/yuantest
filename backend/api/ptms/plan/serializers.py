# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from rest_framework import serializers, status
from api.ptms.models import Plan
from api.system.user.serializers import UserSerializer

class PlanSerializer(CustomModelSerializer):
    """
    测试计划-序列化器
    """
    owner_id = serializers.IntegerField()
    # 使用嵌套的用户对象来表示关系的目标
    # owner = UserSerializer(read_only=True)

    # 使用目标上的字段来表示关系的目标
    owner = serializers.SlugRelatedField(slug_field="username", read_only=True)
    class Meta:
        model = Plan
        fields = "__all__"
        read_only_fields = ["id"]

class PlanCreateUpdateSerializer(CustomModelSerializer):
    """
    测试计划-序列化器
    """
    class Meta:
        model = Plan
        fields = "__all__"
        read_only_fields = ["id"]
    