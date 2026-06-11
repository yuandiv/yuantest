# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from apps.oms.host.models import Host
from apps.oms.host.serializers import HostSerializer
from apps.oms.host.filters import HostFilterSet
from apps.oms.host.resources import HostResouces


class NodeViewSet(CustomModelViewSet):
    """
    节点管理接口（兼容层，实际查询 Host category=executor）
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = Host.objects.filter(category="executor")
    serializer_class = HostSerializer
    filterset_class = HostFilterSet
    import_resources = HostResouces
    export_resources = HostResouces

    def perform_create(self, serializer):
        """创建节点时自动设置 category 为 executor"""
        serializer.save(category="executor")
