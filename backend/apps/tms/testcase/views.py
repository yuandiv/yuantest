# -*- coding: utf-8 -*-

from rest_framework.decorators import action
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from .models import TestCase
from .serializers import *
from .resources import *
from .filters import *
from datetime import datetime
from .project import load_project, build_project
from .adapters.registry import get_adapter
from apps.pms.product.models import Product
from apps.pms.module.models import Module
import os


class TestCaseViewSet(CustomModelViewSet):
    """
    测试用例管理接口
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = TestCase.objects.all()
    serializer_class = TestCaseSerializer
    filterset_class = TestCaseFilterSet
    import_resources = TestCaseImportResouces
    export_resources = TestCaseExportResouces

    @action(detail=True, methods=["GET"])
    def template(self, request, *args, **kwargs):
        """根据用例步骤和产品框架类型生成脚本模板"""
        testcase = TestCase.objects.filter(id=kwargs.get("pk")).first()
        if not testcase:
            return JsonResponse(data="", msg="用例不存在")
        product = testcase.product
        adapter = get_adapter(product.framework_type)
        template_content = adapter.generate_template(testcase)
        return JsonResponse(data=template_content, msg="模板生成成功")

    @action(detail=False, methods=["POST"])
    def import_script(self, request, *args, **kwargs):
        """从本地目录导入脚本到数据库（根据产品框架类型选择适配器）"""
        local_path = request.data.get("path")
        product_id = request.data.get("product")
        product = Product.objects.filter(id=product_id).first()

        if not product:
            return JsonResponse(data=[], msg="产品不存在")

        if os.path.basename(local_path) != product.number.lower():
            return JsonResponse(data=[], msg="路径与产品编号不匹配")

        load_project(local_path, product, Product, Module)

        return JsonResponse(data=[], msg="导入成功")

    @action(detail=False, methods=["POST"])
    def export_script(self, request, *args, **kwargs):
        """从数据库导出脚本到本地目录（根据产品框架类型选择适配器）"""
        local_path = request.data.pop("path")
        filters_dict = {k: v for k, v in request.data.items()}
        testcases = TestCase.objects.filter(**filters_dict).all()
        product = testcases.first().product if testcases.exists() else None
        if product:
            build_project(local_path, product, None, testcases)
        return JsonResponse(data=[], msg="导出成功")

    @action(detail=False, methods=["POST"])
    def sync_to_git(self, request, *args, **kwargs):
        """推送脚本到 Git 仓库"""
        product_id = request.data.get("product")
        product = Product.objects.filter(id=product_id).first()
        if not product:
            return JsonResponse(data=[], msg="产品不存在")
        try:
            from .services.sync_service import SyncService
            result = SyncService().sync_to_git(product)
            return JsonResponse(data=result, msg="同步成功")
        except Exception as e:
            return JsonResponse(data=[], msg=f"同步失败: {str(e)}")

    @action(detail=False, methods=["POST"])
    def sync_from_git(self, request, *args, **kwargs):
        """从 Git 仓库拉取脚本"""
        product_id = request.data.get("product")
        product = Product.objects.filter(id=product_id).first()
        if not product:
            return JsonResponse(data=[], msg="产品不存在")
        try:
            from .services.sync_service import SyncService
            result = SyncService().sync_from_git(product)
            return JsonResponse(data=result, msg="同步成功")
        except Exception as e:
            return JsonResponse(data=[], msg=f"同步失败: {str(e)}")

    @action(detail=False, methods=["GET"])
    def script_history(self, request, *args, **kwargs):
        """获取脚本版本历史"""
        product_id = request.query_params.get("product")
        product = Product.objects.filter(id=product_id).first()
        if not product:
            return JsonResponse(data=[], msg="产品不存在")
        try:
            from .services.sync_service import SyncService
            result = SyncService().get_history(product)
            return JsonResponse(data=result, msg="获取成功")
        except Exception as e:
            return JsonResponse(data=[], msg=f"获取失败: {str(e)}")

    @action(detail=False, methods=["POST"])
    def script_revert(self, request, *args, **kwargs):
        """回滚脚本到指定版本"""
        product_id = request.data.get("product")
        commit_hash = request.data.get("commit")
        product = Product.objects.filter(id=product_id).first()
        if not product:
            return JsonResponse(data=[], msg="产品不存在")
        if not commit_hash:
            return JsonResponse(data=[], msg="缺少 commit 参数")
        try:
            from .services.sync_service import SyncService
            result = SyncService().revert_to(product, commit_hash)
            return JsonResponse(data=result, msg="回滚成功")
        except Exception as e:
            return JsonResponse(data=[], msg=f"回滚失败: {str(e)}")
