# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from .models import Requirement, RequirementOperate
from .serializers import *
from .resources import *
from .filters import *
from .permission import *
from utils.tree import list2tree

REQUIREMENT_TRANSITIONS = {
    "draft": [
        {
            "target": "reviewing",
            "label": "提交评审",
            "operation": "REVIEW",
            "permission": "pms:requirement:review",
        },
    ],
    "reviewing": [
        {
            "target": "activated",
            "label": "确认通过",
            "operation": "REVIEW",
            "permission": "pms:requirement:review",
        },
        {
            "target": "draft",
            "label": "有待明确",
            "operation": "REVIEW",
            "permission": "pms:requirement:review",
        },
        {
            "target": "closed",
            "label": "拒绝",
            "operation": "REVIEW",
            "permission": "pms:requirement:review",
        },
    ],
    "activated": [
        {
            "target": "reviewing",
            "label": "变更",
            "operation": "CHANGE",
            "permission": "pms:requirement:change",
        },
        {
            "target": "closed",
            "label": "关闭",
            "operation": "CLOSE",
            "permission": "pms:requirement:close",
        },
    ],
    "closed": [
        {
            "target": "draft",
            "label": "激活",
            "operation": "ACTIVE",
            "permission": "pms:requirement:active",
        },
    ],
}


class RequirementViewSet(CustomModelViewSet):
    """
    需求管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = Requirement.objects.all()
    serializer_class = RequirementSerializer
    lookup_value_regex = "[0-9a-f-]{36}"
    list_serializer_class = ListRequirementSerializer
    create_serializer_class = CreateUpdateRequirementSerializer
    update_serializer_class = CreateUpdateRequirementSerializer
    filterset_class = RequirementFilterSet
    import_resources = RequirementResouces
    export_resources = RequirementResouces
    permission_classes = [RequirementPermission]

    def update(self, request, *args, **kwargs):
        instance = self.get_object()
        new_status = request.data.get("status")
        if new_status and new_status != instance.status:
            valid_transitions = REQUIREMENT_TRANSITIONS.get(instance.status, [])
            transition = next(
                (t for t in valid_transitions if t["target"] == new_status), None
            )
            if not transition:
                return JsonResponse(
                    code=400,
                    msg=f"非法状态转换：{instance.status} → {new_status}",
                )
            # 校验用户是否拥有对应操作的权限
            user = request.user
            if not user.is_superuser and not user.has_perm(transition["permission"]):
                return JsonResponse(
                    code=403,
                    msg=f"您没有权限执行该操作（需要 {transition['permission']} 权限）",
                )
        return super().update(request, *args, **kwargs)

    @action(detail=False, methods=["GET"])
    def treeselect(self, request, *args, **kwargs):
        queryset = self.filter_queryset(self.get_queryset())
        serializer = RequirementTreeSelectSerializer(
            queryset, many=True, request=request
        )
        data = list2tree(serializer.data)
        return JsonResponse(data=data, msg="获取成功")

    @action(detail=True, methods=["GET"])
    def transitions(self, request, pk=None):
        instance = self.get_object()
        user = request.user
        transitions = REQUIREMENT_TRANSITIONS.get(instance.status, [])
        result = []
        for t in transitions:
            item = {**t}
            item["reachable"] = True
            item["has_permission"] = user.is_superuser or user.has_perm(
                t["permission"]
            )
            result.append(item)
        return JsonResponse(
            data={"current": instance.status, "transitions": result}, msg="获取成功"
        )


class RequirementOperateViewSet(CustomModelViewSet):
    queryset = RequirementOperate.objects.all()
    serializer_class = RequirementOperateSerializer
    create_serializer_class = RequirementOperateCreateAndUpdateSerializer
    update_serializer_class = RequirementOperateCreateAndUpdateSerializer
    filterset_class = RequirementOperateFilterSet
