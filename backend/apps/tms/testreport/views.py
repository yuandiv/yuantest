# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from rest_framework.response import Response
from core.viewset import CustomModelViewSet
from .models import TestReport
from .serializers import *
from .filters import *


class TestReportViewSet(CustomModelViewSet):
    """
    测试报告-视图
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    generate: 自动生成报告内容
    """

    queryset = TestReport.objects.all()
    serializer_class = TestReportSerializer
    list_serializer_class = ListTestReportSerializer
    filterset_class = TestReportFilterSet

    @action(methods=["post"], detail=True, url_path="generate")
    def generate(self, request, pk=None):
        """自动生成测试报告内容

        请求体:
            job_id: 执行任务ID（可选，自动关联最近执行记录）
            execution_id: 执行记录ID（可选，指定特定执行记录）
        """
        from apps.tools.ai.business_tools import _generate_test_report

        instance = self.get_object()
        args = {
            "report_id": str(instance.id),
            "job_id": request.data.get("job_id"),
            "execution_id": request.data.get("execution_id"),
        }

        result = _generate_test_report(args, user=request.user)
        if "error" in result:
            return Response(result, status=400)

        # 重新获取更新后的报告
        instance.refresh_from_db()
        serializer = self.get_serializer(instance)
        return Response({
            "msg": "报告内容已自动生成",
            "report": serializer.data,
            "content_summary": result,
        })
