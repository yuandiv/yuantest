# -*- coding: utf-8 -*-

from api.system.role.models import *
from api.system.dept.serializers import *
from api.utils.validator import CustomUniqueValidator
from api.utils.serializers import CustomModelSerializer

class RoleSerializer(CustomModelSerializer):
    """
    角色-序列化器
    """

    class Meta:
        model = Role
        fields = "__all__"
        read_only_fields = ["id"]


# class RoleCreateUpdateSerializer(CustomModelSerializer):
#     """
#     角色管理 创建/更新时的列化器
#     """
#     menu = MenuSerializer(many=True, read_only=True)
#     dept = DeptSerializer(many=True, read_only=True)
#     permission = MenuButtonSerializer(many=True, read_only=True)
#     key = serializers.CharField(max_length=50,
#                                 validators=[CustomUniqueValidator(queryset=Role.objects.all(), message="权限字符必须唯一")])
#     name = serializers.CharField(max_length=50, validators=[
#                                  CustomUniqueValidator(queryset=Role.objects.all())])

#     def validate(self, attrs: dict):
#         return super().validate(attrs)

#     def save(self, **kwargs):
#         data = super().save(**kwargs)
#         data.dept.set(self.initial_data.get('dept', []))
#         data.menu.set(self.initial_data.get('menu', []))
#         data.permission.set(self.initial_data.get('permission', []))
#         return data

#     class Meta:
#         model = Role
#         fields = '__all__'