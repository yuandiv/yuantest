# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.pms.models import Module
from apps.pms.module.serializers import *
from apps.pms.module.resources import *
from apps.pms.module.filters import *
from utils.tree import list2tree


class ModuleViewSet(CustomModelViewSet):
    """
    协议管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = Module.objects.all()
    serializer_class = ModuleSerializer
    list_serializer_class = ListModuleSerializer
    filter_class = ModuleFilter
    import_resources = ModuleResouces
    export_resources = ModuleResouces

    @action(methods=["GET"], detail=False, permission_classes=[])
    def prefix(self, request, *args, **kwargs):
        module = Module.objects.get(id=request.query_params["id"])

        prefix_list = [module.product.number]
        # 检查是否有父模块，如果有，添加相关信息
        if module.parent:
            prefix_list.append(module.parent.number)

            # 再检查父模块的父模块
            if module.parent.parent:
                prefix_list.insert(1, module.parent.parent.number)  # 确保顺序正确
        prefix_list.append(module.number)
        data = "_".join(prefix_list)
        return JsonResponse(data=data, msg="获取成功")

    @action(methods=["GET"], detail=False, permission_classes=[])
    def treeselect(self, request, *args, **kwargs):
        queryset = self.filter_queryset(self.get_queryset())
        serializer = ModuleTreeSelectSerializer(queryset, many=True, request=request)
        data = list2tree(serializer.data)
        return JsonResponse(data=data, msg="获取成功")
