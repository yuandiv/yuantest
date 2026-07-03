# -*- coding: utf-8 -*-

from collections import defaultdict
from rest_framework.decorators import action
from rest_framework.permissions import IsAuthenticated
from core.viewset import CustomModelViewSet
from core.response import JsonResponse
from apps.pms.models import Product
from apps.sys.models import DictData


class DashboardViewSet(CustomModelViewSet):
    """首页仪表盘接口"""

    queryset = Product.objects.none()
    permission_classes = [IsAuthenticated]

    @action(detail=False, methods=["get"])
    def statistics(self, request):
        """获取所有产品的汇总统计数据"""
        products = Product.objects.all()

        total_counts = {
            "requirement": 0,
            "module": 0,
            "version": 0,
            "job": 0,
            "testcase": 0,
            "bug": 0,
            "testdesign": 0,
        }
        timed_counts = {
            "requirement": [],
            "module": [],
            "version": [],
            "job": [],
            "testcase": [],
            "bug": [],
            "testdesign": [],
        }
        reqs_status_merged = defaultdict(int)
        cases_status_merged = defaultdict(int)
        bugs_status_merged = defaultdict(int)

        # 统计属性列表（循环内外共用，必须在循环外定义以避免产品为空时未绑定）
        attr_names = ["requirement", "module", "version", "job", "testcase", "bug", "testdesign"]

        for product in products:
            # 累加 total_counts
            for attr in attr_names:
                total_counts[attr] += getattr(product, f"{attr}_set").count()

            # 合并 timed_counts
            for attr in attr_names:
                for item in getattr(product, f"{attr}_set").iterator():
                    if item.create_time:
                        date_key = item.create_time.strftime("%Y-%m-%d")
                        timed_counts[attr].append(date_key)

            # 合并 reqs_status
            for req in product.requirement_set.iterator():
                dict_map = DictData.objects.filter(
                    type="pms_req_status", value=req.status
                ).first()
                if dict_map:
                    reqs_status_merged[dict_map.label] += 1

            # 合并 cases_status
            for tc in product.testcase_set.iterator():
                dict_map = DictData.objects.filter(
                    type="tms_job_status", value=tc.status
                ).first()
                if dict_map:
                    cases_status_merged[dict_map.label] += 1

            # 合并 bugs_status
            for bug in product.bug_set.iterator():
                dict_map = DictData.objects.filter(
                    type="tms_bug_status", value=bug.status
                ).first()
                if dict_map:
                    bugs_status_merged[dict_map.label] += 1

        # 将 timed_counts 中的日期列表转换为 [{name, value}] 格式
        for attr in attr_names:
            date_counts = defaultdict(int)
            for date_key in timed_counts[attr]:
                date_counts[date_key] += 1
            timed_counts[attr] = [
                {"name": name, "value": count}
                for name, count in sorted(date_counts.items())
            ]

        # 转换 status 字典为列表格式
        reqs_status = [
            {"name": name, "value": count}
            for name, count in reqs_status_merged.items()
        ]
        cases_status = [
            {"name": name, "value": count}
            for name, count in cases_status_merged.items()
        ]
        bugs_status = [
            {"name": name, "value": count}
            for name, count in bugs_status_merged.items()
        ]

        data = {
            "product_count": products.count(),
            "total_counts": total_counts,
            "timed_counts": timed_counts,
            "reqs_status": reqs_status,
            "cases_status": cases_status,
            "bugs_status": bugs_status,
        }

        return JsonResponse(data=data, msg="获取成功")
