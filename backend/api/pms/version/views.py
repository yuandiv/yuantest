# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.pms.models import Version,Module
# from api.utils.tree_utils import testcase2tree
from api.pms.version.serializers import *

class VersionViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Version.objects.all()
    serializer_class = VersionSerializer
    create_serializer_class = VersionCerateUpdateSerializer
    update_serializer_class = VersionCerateUpdateSerializer

    @action(methods=['GET'], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        data = []
        if('product' in request.query_params):
            queryset = Version.objects.filter(product = request.query_params['product'])
            def f(x):
                x.children = x.pms_mod_version.all()
                return x
            # for q in queryset:
            #     queryset[q].children = q.pms_mod_version.all()
            queryset = list(map(f,queryset))    
            serializer = VersionTreeSelectSerializer(queryset, many=True, request=request)
            data = testcase2tree(None,serializer.data)
        return JsonResponse(data=data, msg="获取成功")

def testcase2tree(index,dict_list,sub_field='children',pid_field='parent',id_field='id'):
    sub = []
    for x in dict_list:
        if(x[pid_field]==index):
            x[sub_field]=testcase2tree(x[id_field],dict_list)
            sub.append(x)
    return sub