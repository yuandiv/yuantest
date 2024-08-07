# -*- coding: utf-8 -*-
import re
from django.db.models import F
from django.contrib.auth.models import AnonymousUser
from rest_framework.permissions import BasePermission
from typing import Any, List
from rest_access_policy import AccessPolicy
from apps.sys.models import WhiteList


class UserAccessPolicy(AccessPolicy):
    """
    自定义用户组/角色值
    """

    def get_user_group_values(self, user) -> List[str]:
        return list(user.roles.values_list("key", flat=True))


class CustomAccessPolicy(UserAccessPolicy):
    """自定义访问策略"""

    id_prefix = "id:"
    group_prefix = "role:"


class AnonymousUserPermission(BasePermission):
    """
    匿名用户权限
    """

    def has_permission(self, request, view):
        if isinstance(request.user, AnonymousUser):
            return False
        return True


class CustomPermission(CustomAccessPolicy, BasePermission):
    """自定义权限"""

    # def has_permission(self, request, view):
    #     if isinstance(request.user, AnonymousUser):
    #         return False
    #     # 判断是否是超级管理员
    #     if request.user.is_superuser:
    #         return True
    #     else:
    #         # 1、对ViewSet下的def方法进行权限判断
    #         is_head = getattr(view, "head", None)
    #         if is_head:
    #             head_kwargs = getattr(view.head, "kwargs", None)
    #             if head_kwargs:
    #                 _permission_classes = getattr(
    #                     head_kwargs, "permission_classes", None
    #                 )
    #                 # 当权限为空时,则可以访问
    #                 if _permission_classes is None:
    #                     return True

    #         # 2、对黑白名单进行权限判断
    #         # 当前请求接口
    #         # api = request.path
    #         # 当前请求方法
    #         # method = request.method
    #         # methodList = ["GET", "POST", "PUT", "DELETE", "OPTIONS"]
    #         # method = methodList.index(method)
    #         # 2.1、对白名单进行权限判断
    #         # white_list = WhiteList.objects.values(
    #         #     permission__api=F("url"), permission__method=F("method")
    #         # )
    #         # white_list = [
    #         #     str(item.get("permission__api").replace("{id}", ".*?"))
    #         #     + ":"
    #         #     + str(item.get("permission__method"))
    #         #     for item in white_list
    #         #     if item.get("permission__api")
    #         # ]
    #         # ********#
    #         if not hasattr(request.user, "roles"):
    #             return False
    #         # userApiList = request.user.roles.values(
    #         #     "permission__api", "permission__method"
    #         # )  # 获取当前用户的角色拥有的所有接口
    #         # ApiList = [
    #         #     str(item.get("permission__api").replace("{id}", ".*?"))
    #         #     + ":"
    #         #     + str(item.get("permission__method"))
    #         #     for item in userApiList
    #         #     if item.get("permission__api")
    #         # ]
    #         # new_api_ist = white_list + ApiList
    #         # new_api = api + ":" + str(method)
    #         # for item in new_api_ist:
    #         #     matchObj = re.match(item, new_api, re.M | re.I)
    #         #     if matchObj is None:
    #         #         continue
    #         #     else:
    #         #         return True
    #         # else:
    #         #     return False
