# -*- coding: utf-8 -*-

from api.utils.serializers import CustomModelSerializer
from api.system.post.models import *

class PostSerializer(CustomModelSerializer):
    """
    字典-序列化器
    """
    class Meta:
        model = Post
        fields = "__all__"
        read_only_fields = ["id"]
