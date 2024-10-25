# -*- coding: utf-8 -*-

from core.viewset import CustomModelViewSet
from rest_framework.decorators import action
from .utils.gen_outline import generate_outline
from apps.sys.models import DictData
from bs4 import BeautifulSoup
from .models import TestPlan
from .serializers import *
from .resources import *
from .filters import *


class TestPlanViewSet(CustomModelViewSet):
    """
    测试计划-视图
    list:查询
    create:新增
    update:修改
    retrieve:单例
    destroy:删除
    """

    queryset = TestPlan.objects.all()
    serializer_class = TestPlanSerializer
    list_serializer_class = ListTestPlanSerializer
    filterset_class = TestPlanFilterSet
    import_resources = TestPlanImportResouces
    export_resources = TestPlanExportResouces

    @action(detail=True, methods=["POST"])
    def outline(self, request, pk=None, *args, **kwargs):
        testplan = TestPlan.objects.prefetch_related("requirements__testcase_set").get(
            id=pk
        )

        # 加载并构建分类标签映射字典
        classify_values = {req.classify for req in testplan.requirements.all()}
        classify_map = DictData.objects.filter(
            type="pms_req_classify", value__in=classify_values
        ).values_list("value", "label")
        classify_map = dict(classify_map)

        dataset = []
        classify_dict = {}

        # 预加载和缓存测试计划的测试用例IDs
        testplan_testcase_ids = set(testplan.testcases.values_list("id", flat=True))

        for requirement in testplan.requirements.all():
            classify_name = classify_map.get(
                requirement.classify, "Unknown Classification"
            )
            # 检查是否已经添加了这个分类
            if classify_name not in classify_dict:
                classify_node = {"name": classify_name, "children": []}
                classify_dict[classify_name] = classify_node
                dataset.append(classify_node)

            testcases_data = [
                {
                    "name": tc.name,
                    "steps": tc.steps,
                    "remark": (
                        BeautifulSoup(tc.remark, "lxml").get_text(strip=True)
                        if tc.remark
                        else ""
                    ),
                    "precondition": tc.precondition,
                }
                for tc in requirement.testcase_set.all()
                if tc.id in testplan_testcase_ids
            ]

            classify_node["children"].append(
                {
                    "name": requirement.name,
                    "children": testcases_data,
                }
            )
        return generate_outline(dataset=dataset)
