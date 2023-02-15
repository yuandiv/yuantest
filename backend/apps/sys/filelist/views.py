# -*- coding: utf-8 -*-

import os
from apps.sys.models import FileList
from apps.sys.filelist.serializers import FileSerializer
from utils.viewset import CustomModelViewSet
from utils.json_response import JsonResponse
from utils.tree_utils import get_folder_tree
from rest_framework.decorators import action
from django.http import FileResponse
from application.settings import BASE_DIR,MEDIA_ROOT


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

    @action(methods=['POST'], detail=False, permission_classes=[])
    def download(self, request, pk=None, *args, **kwargs):
        file_name = request.data.get('url')
        response = FileResponse(open(file_name, 'rb'))
        return response

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        data = get_folder_tree(os.path.join(BASE_DIR,MEDIA_ROOT))
        return JsonResponse(data=data, msg="获取成功")