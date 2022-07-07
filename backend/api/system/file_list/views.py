# -*- coding: utf-8 -*-

from api.system.models import FileList
from api.system.file_list.serializers import FileSerializer
from api.utils.viewset import CustomModelViewSet

class FileViewSet(CustomModelViewSet):
    """
    文件管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = FileList.objects.all()
    serializer_class = FileSerializer
    filter_fields = ['name', ]
    permission_classes = []