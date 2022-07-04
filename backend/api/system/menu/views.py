# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from api.utils.viewset import CustomModelViewSet
from api.utils.json_response import JsonResponse
from api.system.menu.models import *
from api.system.menu.serializers import *
from rest_framework.response import Response

# class MenuButtonViewSet(CustomModelViewSet):
#     """
#     菜单按钮接口
#     list:查询
#     create:新增
#     update:修改
#     retrieve:单例
#     destroy:删除
#     """
#     queryset = MenuButton.objects.all()
#     serializer_class = MenuButtonSerializer
#     extra_filter_backends = []


class MenuViewSet(CustomModelViewSet):
    """
    菜单管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """
    queryset = Menu.objects.all()
    serializer_class = MenuSerializer
    create_serializer_class = MenuCreateSerializer
    update_serializer_class = MenuCreateSerializer
    search_fields = ['name', 'status']
    filter_fields = ['parent', 'name', 'status',
                     'is_link', 'visible', 'cache', 'is_catalog']
    extra_filter_backends = []

    @action(methods=['GET'], detail=True, permission_classes=[])
    def web_router(self, request):
        """用于前端获取当前角色的路由"""
        user = request.user
        queryset = self.queryset.filter(status=1)
        if not user.is_superuser:
            menuIds = user.role.values_list('menu__id', flat=True)
            queryset = Menu.objects.filter(id__in=menuIds, status=1)
        serializer = WebRouterSerializer(queryset, many=True, request=request)
        data = serializer.data
        return Response(data=serializer.data, msg="success")
        # return JsonResponse(data=data, total=len(data), msg="获取成功")