# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.system.dept.models import *
from api.system.dept.serializers import *

class DeptViewSet(CustomModelViewSet):
    """
    部门管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Dept.objects.all()
    serializer_class = DeptSerializer
    create_serializer_class = DeptCreateUpdateSerializer
    update_serializer_class = DeptCreateUpdateSerializer
    # extra_filter_backends = []

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = Dept.objects.all()
        serializer = DeptSerializer(queryset, many=True, request=request)
        data = list_to_tree(0,serializer.data)
        return JsonResponse(data=data, msg="获取成功")

    @action(methods=['GET'], detail=False, permission_classes=[])
    def exclude(self, request, *args, **kwargs):
        queryset = Dept.objects.filter().exclude(id=kwargs.get('pk')).all()
        serializer = DeptSerializer(queryset, many=True, request=request)
        data = serializer.data
        return JsonResponse(data=data, msg="获取成功")

def list_to_tree(index,dict_list,sub_field='children',pid_field='parent',id_field='id'):
    sub = []
    for x in dict_list:
        if(x[pid_field]==index):
            x[sub_field]=list_to_tree(x[id_field],dict_list)
            sub.append(x)
    return sub