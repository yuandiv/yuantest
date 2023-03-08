# -*- coding: utf-8 -*-
import hashlib
from django.utils.translation import gettext_lazy as _
from django.contrib.auth.hashers import make_password
from requests import request
from apps.sys.models import Users, Dept
from core.serializers import CustomModelSerializer
from core.validator import CustomValidationError, CustomUniqueValidator
from rest_framework import serializers, status
from apps.sys.dept.serializers import DeptSerializer
from apps.sys.role.serializers import RoleSerializer


class UserSerializer(CustomModelSerializer):
    """
    用户管理-序列化器
    """
    dept_id = serializers.CharField()
    dept = serializers.SerializerMethodField(read_only=True)
    roles = serializers.SerializerMethodField(read_only=True)

    def get_dept(self, instance):
        queryset = Dept.objects.filter(id=instance.dept.id)
        serializer = DeptSerializer(queryset, many=True, request=self.request)
        return serializer.data[0]

    def get_roles(self, instance):
        queryset = instance.roles.all()
        serializer = RoleSerializer(queryset, many=True, request=self.request)
        return serializer.data

    class Meta:
        model = Users
        read_only_fields = ["id"]
        exclude = ['password']
        extra_kwargs = {
            'post': {'required': False},
        }


class UserCreateSerializer(CustomModelSerializer):
    """
    用户新增-序列化器
    """
    username = serializers.CharField(max_length=50, validators=[
                                     CustomUniqueValidator(queryset=Users.objects.all(), message="账号必须唯一")])
    password = serializers.CharField(required=False, default=make_password(
        hashlib.md5('admin123456'.encode(encoding='UTF-8')).hexdigest()))

    def create(self, validated_data):
        user = super().create(validated_data)
        user.set_password(validated_data['password'])
        user.save()
        return user

    class Meta:
        model = Users
        fields = "__all__"
        read_only_fields = ["id"]
        extra_kwargs = {
            'post': {'required': False},
        }


class UserUpdateSerializer(CustomModelSerializer):
    """
    用户修改-序列化器
    """
    username = serializers.CharField(max_length=50, validators=[
                                     CustomUniqueValidator(queryset=Users.objects.all(), message="账号必须唯一")])
    password = serializers.CharField(required=False, allow_blank=True)

    def save(self, **kwargs):
        data = super().save(**kwargs)
        data.post.set(self.initial_data.get('post', []))
        return data

    class Meta:
        model = Users
        read_only_fields = ["id"]
        fields = "__all__"
        extra_kwargs = {
            'post': {'required': False, 'read_only': True},
        }
