# -*- coding: utf-8 -*-
import hashlib
from django.utils.translation import gettext_lazy as _
from django.contrib.auth.hashers import make_password
from requests import request
from apps.system.models import Users, Dept
from apps.utils.serializers import CustomModelSerializer
from apps.utils.validator import CustomValidationError, CustomUniqueValidator
from rest_framework import serializers, status
from apps.system.dept.serializers import DeptSerializer
from apps.system.role.serializers import RoleSerializer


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
        queryset = instance.role.all()
        serializer = RoleSerializer(queryset, many=True, request=self.request)
        return serializer.data

    class Meta:
        model = Users
        read_only_fields = ["id"]
        exclude = ['password']
        extra_kwargs = {
            'post': {'required': False},
        }


class UserProfileSerializer(CustomModelSerializer):
    """个人中心序列化器"""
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


class ExportUserProfileSerializer(CustomModelSerializer):
    """
    用户导出 序列化器
    """
    last_login = serializers.DateTimeField(
        format="%Y-%m-%d %H:%M:%S", required=False, read_only=True)
    dept__deptName = serializers.CharField(source='dept.deptName', default='')
    dept__owner = serializers.CharField(source='dept.owner', default='')
    gender = serializers.CharField(source='get_gender_display', read_only=True)

    class Meta:
        model = Users
        fields = ('username', 'name', 'email', 'mobile', 'gender', 'is_active', 'last_login', 'dept__deptName',
                  'dept__owner')


class UserProfileImportSerializer(CustomModelSerializer):

    def save(self, **kwargs):
        data = super().save(**kwargs)
        password = hashlib.new('md5', str(self.initial_data.get(
            'password', '')).encode(encoding='UTF-8')).hexdigest()
        data.set_password(password)
        data.save()
        return data

    def run_validation(self, data={}):
        # 把excel 数据进行格式转换
        if type(data) is dict:
            data['role'] = str(data['role']).split(',')
            data['dept_id'] = str(data['dept']).split(',')
            data['gender'] = {'男': '1', '女': '0',
                              '未知': '2'}.get(data['gender'])
            data['is_active'] = {'启用': True,
                                 '禁用': False}.get(data['is_active'])
        return super().run_validation(data)

    class Meta:
        model = Users
        exclude = ('password', 'post', 'user_permissions',
                   'groups', 'is_superuser', 'date_joined')
