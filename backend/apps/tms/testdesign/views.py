# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from rest_framework.response import Response
from core.viewset import CustomModelViewSet
from .models import TestDesign
from .serializers import *
from .filters import *

VALID_REVIEW_TRANSITIONS = {
    "draft": ["reviewing"],
    "reviewing": ["approved", "rejected"],
    "rejected": ["reviewing", "draft"],
    "approved": ["draft"],
}


class TestDesignViewSet(CustomModelViewSet):
    """
    测试设计-视图
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    review: 评审操作（approve/reject/submit_review）
    """

    queryset = TestDesign.objects.all()
    serializer_class = TestDesignSerializer
    list_serializer_class = ListTestDesignSerializer
    filterset_class = TestDesignFilterSet

    @action(methods=["post"], detail=True, url_path="review")
    def review(self, request, pk=None):
        """测试设计评审操作

        请求体:
            action: "approve"(通过) / "reject"(驳回) / "submit"(提交评审)
            comment: 评审意见（可选）
        """
        instance = self.get_object()
        action_type = request.data.get("action", "")
        comment = request.data.get("comment", "")

        action_to_status = {
            "submit": "reviewing",
            "approve": "approved",
            "reject": "rejected",
        }

        target_status = action_to_status.get(action_type)
        if not target_status:
            return Response(
                {"error": f"无效的评审操作: {action_type}，可选: submit/approve/reject"},
                status=400,
            )

        current = instance.review_status
        valid_targets = VALID_REVIEW_TRANSITIONS.get(current, [])
        if target_status not in valid_targets:
            return Response(
                {
                    "error": f"非法评审状态转换: {current} → {target_status}",
                    "current_status": current,
                    "valid_transitions": valid_targets,
                },
                status=400,
            )

        instance.review_status = target_status
        instance.save(update_fields=["review_status", "update_time"])

        return Response({
            "id": str(instance.id),
            "name": instance.name,
            "review_status": target_status,
            "previous_status": current,
            "comment": comment,
        })
