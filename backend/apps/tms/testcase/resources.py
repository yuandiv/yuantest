# -*- coding: utf-8 -*-

import re
import json
from core.resources import CustomerModelResource
from import_export.fields import Field
from import_export.widgets import ForeignKeyWidget
from apps.pms.models import Product, Module
from apps.tms.models import TestCase
from apps.pms.module.widgets import ModuleForeignKeyWidget
from apps.sys.models import DictData


class TestCaseImportResouces(CustomerModelResource):
    product = Field(attribute="product", widget=ForeignKeyWidget(Product, field="name"))
    module = Field(
        attribute="module", widget=ModuleForeignKeyWidget(Module, field="name")
    )

    def import_row(self, row, instance, **kwargs):
        if row.get("steps"):
            step = [i for i in row["steps"].split("\n") if (i != "")]
            exp = [i for i in row["预期结果"].split("\n") if (i != "")]
            step_info = []
            for i in range(0, len(step)):
                item = {
                    "id": i + 1,
                    "step": re.sub(r"^\d+.", "", step[i]),
                    "exp": re.sub(r"^\d+.", "", exp[i]),
                }
                step_info.append(item)
            row["steps"] = json.dumps(step_info)
            row.pop("预期结果")
        row["level"] = DictData.objects.get(
            type="tms_tc_level", label=row.get("level")
        ).value
        row["type"] = DictData.objects.get(
            type="tms_tc_type", label=row.get("type")
        ).value
        row["stage"] = DictData.objects.get(
            type="tms_tc_stage", label=row.get("stage")
        ).value
        return super().import_row(row, instance, **kwargs)

    class Meta:
        model = TestCase
        fields = (
            "number",
            "name",
            "product",
            "module",
            "level",
            "type",
            "stage",
            "isauto",
            "precondition",
            "steps",
            "remark",
        )
        import_id_fields = ("number",)
        export_order = fields


class TestCaseExportResouces(CustomerModelResource):
    product = Field(attribute="product", widget=ForeignKeyWidget(Product, field="name"))
    module = Field(attribute="module", widget=ModuleForeignKeyWidget(Module, field="name"))
    step = Field(column_name="操作步骤")
    exp = Field(column_name="预期结果")

    class Meta:
        model = TestCase
        fields = (
            "number",
            "name",
            "product",
            "module",
            "level",
            "type",
            "stage",
            "isauto",
            "precondition",
            "step",
            "exp",
            "remark",
        )
        import_id_fields = ("number",)
        export_order = fields

    @staticmethod
    def dehydrate_level(instance: TestCase):
        return DictData.objects.get(type="tms_tc_level", value=instance.level).label

    @staticmethod
    def dehydrate_type(instance: TestCase):
        return DictData.objects.get(type="tms_tc_type", value=instance.type).label

    @staticmethod
    def dehydrate_stage(instance: TestCase):
        return DictData.objects.get(type="tms_tc_stage", value=instance.stage).label

    @staticmethod
    def dehydrate_step(instance: TestCase):
        content = ""
        for step in instance.steps:
            content = content + "%s.%s\n" % (step.get("id"), step.get("step"))
        return content

    @staticmethod
    def dehydrate_exp(instance: TestCase):
        content = ""
        for step in instance.steps:
            content = content + "%s.%s\n" % (step.get("id"), step.get("exp"))
        return content
