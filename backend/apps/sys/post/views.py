# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from utils.viewset import CustomModelViewSet
from utils.json_response import JsonResponse
from apps.sys.models import Post
from apps.sys.post.serializers import *


class PostViewSet(CustomModelViewSet):
    """
    字典管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Post.objects.all()
    serializer_class = PostSerializer
